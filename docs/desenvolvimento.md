# Desenvolvimento

Como o código está organizado, como configurar o Firebase, rodar, testar e publicar o Emplake.

[← documentação](README.md) · [← README do projeto](../README.md)

## Versões

O app usa Flutter 3.50 e Dart 3.14. A `main` continua com `package:flutter/material.dart`. O motivo
está no [README do projeto](../README.md#flutter-350-e-material_ui).

## Estrutura

```
lib/
  main.dart, app.dart          inicialização, tema, idiomas e MaterialApp.router
  core/
    router.dart                rotas (go_router, StatefulShellRoute) e restauração da última página
    prefs.dart                 SharedPreferences como provider do Riverpod
    theme/                     tema "Planta" a partir da cor semente, claro e escuro
    audio/                     efeitos sonoros e música (começam desligados)
    widgets/                   componentes visuais comuns e o indicador de carregamento
    web/                       cor da barra do navegador acompanhando o tema
  data/                        Firestore: perfil, resolvidos, pulados, placa do dia
  features/
    game/domain/               motor: faixa da conta e parser, avaliação exata, isExprTrue, solver, catálogo, LaTeX
    game/application/          GameController (Riverpod): faixa, cursor, desfazer, relógio, pausa, partida salva
    game/presentation/         faixa com arraste, paleta, LaTeX, árvore lateral, folha de resultado
    adventure/ challenges/     trilha da Aventura e Desafios (telas e recordes)
    daily/                     placa do dia, estatísticas do dia e texto para compartilhar
    educational/               lições do modo Educacional
    achievements/              conquistas e o aviso de conquista
    avatar/                    criador do robô do jogador
    auth/                      login (firebase_ui_auth), Google e modo convidado
    cover/ setup/ history/ settings/ help/ shell/
  l10n/                        textos nos 23 idiomas (ARB e classes geradas)
test/                          testes do motor, do controlador, dos modos e das telas
dev/preview_main.dart          app sem Firebase, com usuário falso, para mexer na interface
tool/gen_arb.py                gera os 23 ARB: a tabela pt/en/es mais tool/l10n/<idioma>.json
tool/gen_catalog_test.dart     mantém assets/catalog.json e gera docs/catalogo/
docs/                          game design, catálogo documentado e imagens do README
```

## Configurar o Firebase (plano Spark, gratuito)

1. Em <https://console.firebase.google.com>, crie o projeto no plano Spark.
2. Em **Authentication → Sign-in method**, ative **E-mail/senha**, **Google** e **Anônimo**. O
   anônimo é o modo convidado.
3. Em **Firestore Database**, crie o banco em modo de produção, na região `southamerica-east1`.
4. No terminal, dentro desta pasta:

   ```sh
   firebase login
   dart pub global run flutterfire_cli:flutterfire configure --platforms=web,android
   firebase use --add            # escolha o projeto criado
   firebase deploy --only firestore:rules
   ```

   O `flutterfire configure` substitui o `lib/firebase_options.dart`.

As regras do Firestore estão em [`firestore.rules`](../firestore.rules). Cada jogador lê e escreve só os
próprios documentos. A única coleção compartilhada é `dailyStats`, a contagem da placa do dia, que só
pode crescer.

## Rodar, testar e publicar

```sh
flutter test                                        # testes
flutter analyze                                     # análise estática
flutter run -d chrome                               # app real (precisa do Firebase)
flutter run -d chrome -t dev/preview_main.dart      # sem Firebase, para mexer na interface
flutter run -d chrome -t dev/preview_main.dart --dart-define=PREVIEW_GUEST=true   # começa sem usuário

flutter build web --release
firebase deploy --only hosting
```

O site fica em <https://emplake.web.app>, o site `emplake` do Firebase Hosting definido em
[`firebase.json`](../firebase.json).

No preview, o Firestore não existe. Por isso, a folha de resultado mostra o aviso de que não foi
possível salvar, e a tela de login do firebase_ui_auth só abre no app real.

## Textos e idiomas

Todos os textos visíveis vêm dos arquivos `lib/l10n/app_<idioma>.arb`, um por idioma, lidos pelo
`flutter_localizations` (`flutter gen-l10n`). Português, inglês e espanhol ficam na tabela de
[`tool/gen_arb.py`](../tool/gen_arb.py), uma linha por texto com as três traduções lado a lado. Os
outros 20 idiomas ficam em [`tool/l10n/`](../tool/l10n/), um JSON por idioma com as mesmas chaves. O
gerador avisa quando falta uma chave, quando um texto perde um marcador como `{n}` e quando sobra uma
chave que não existe mais; o texto que faltar sai em inglês. Para acrescentar ou alterar um texto,
edite a tabela (e os JSON, se for o caso) e rode:

```sh
python tool/gen_arb.py lib/l10n && flutter gen-l10n
```

## Catálogo de placas

O jogo sorteia só placas de [`assets/catalog.json`](../assets/catalog.json), todas com solução
verificada. Para regenerar o catálogo e a documentação em `docs/catalogo/`:

```sh
EMPLAKE_REGEN=1 flutter test tool/gen_catalog_test.dart --plain-name regenerate   # escolhe as placas
flutter test tool/gen_catalog_test.dart --plain-name enrich                        # estrelas, variantes e docs
```

O que cada passo faz está em [docs/catalogo/](catalogo/README.md#como-regenerar).

O teste `test/catalog_test.dart` falha se os documentos ficarem desatualizados.

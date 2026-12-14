# Emplake

Use os quatro dígitos da placa, na ordem, para montar uma igualdade verdadeira.

**Jogar agora: <https://emplake.web.app>**

Trabalho em grupo da disciplina **Desenvolvimento para Dispositivos Móveis**, da Universidade Federal de
São Carlos, com o Prof. José Guimarães. É uma releitura do [Emplake](https://www.cyan-lang.org/emplake/),
jogo concebido pelo Prof. Walter A. Carnielli. Este é o **Trabalho 2**: a continuação do app do
Trabalho 1, refeito a partir do que a avaliação de usabilidade apontou.

**Equipe:** Bruna Scarpelli e Gustavo Sanches Martins Kis.

<p align="center">
  <img src="docs/img/jogo.png" width="300" alt="Partida no celular: a placa 1236 vira 1 × 2 × 3 = 6, com o LaTeX logo abaixo e a paleta de sinais">
  <img src="docs/img/desktop_jogo.png" width="520" alt="A mesma partida no computador, com a árvore da conta no painel lateral">
</p>

## Sumário

1. [Como se joga](#como-se-joga)
2. [Trabalho 2: requisitos](#trabalho-2-requisitos)
3. [Trabalho 1: requisitos que continuam valendo](#trabalho-1-requisitos-que-continuam-valendo)
4. [O que vai além do pedido](#o-que-vai-além-do-pedido)
5. [Decisões de design](#decisões-de-design)
6. [Mais documentação](#mais-documentação)
7. [Créditos](#créditos)

## Como se joga

A conta é montada por extenso, numa linha, como no original:

- arraste um sinal da paleta até o **espaço entre dois números**. No celular também dá para tocar no
  espaço e depois no sinal;
- `+ − × ÷ xʸ` ligam dois números, `√ ∛ −x` vão antes de um número ou de um parêntese aberto, e `!` vai
  depois;
- parênteses, módulo, piso e teto são **blocos separados**: um abre e outro fecha, e cada um entra no
  espaço que o jogador escolher;
- o `=` entra uma única vez e separa os dois lados. A conta segue a precedência usual: `xʸ`, depois
  `× ÷`, depois `+ −`;
- para mudar um sinal de lugar, arraste-o. Para tirar, arraste-o para fora da conta, ou toque nele e
  no `✕`;
- logo abaixo da conta fica o **LaTeX**, sempre visível, com os espaços ainda vazios marcados por `□`.
  Embaixo dele aparecem os valores dos dois lados, como `6 = 6 ✓`.

A árvore da expressão continua no app, mas só como apoio: no computador ela fica num painel lateral, e
no celular abre numa folha pelo botão de árvore no topo.

| Nível | Operadores | Tempo |
|---|---|---|
| Fácil | + − × ÷ ( ) √ ∛ ! xʸ \|x\| ⌊x⌋ ⌈x⌉, e aceita divisão não inteira | 45 s |
| Intermediário | + − × ÷ ( ) √ ∛ ! xʸ \|x\| | 45 s |
| Avançado | + − × ÷ ( ) √ ! \|x\| | 60 s |
| Difícil | + − × ÷ ( ) \|x\| | 75 s |

No computador, as setas movem o cursor entre os espaços. `+ - * / ^ = ( ) | [ ] { } !` inserem os
sinais, e `r`, `c` e `n` inserem `√`, `∛` e `−x`. `Backspace` apaga, `Ctrl+Z` desfaz, `Enter` verifica,
`Esc` pula e `H` pede uma dica.

## Trabalho 2: requisitos

Cada linha diz como o requisito foi atendido e onde ele está no código. A captura abre ao clicar.

| Requisito | Como foi feito | Código | Tela |
|---|---|---|---|
| Ser diferente do Emplake original | O visual de planta técnica, os seis modos de jogo, a árvore ao lado da conta, os valores em tempo real, as dicas em escada e o catálogo verificado não existem no original. Veja [o que vai além do pedido](#o-que-vai-além-do-pedido). | | <details><summary>ver tela</summary><img src="docs/img/desktop_jogo.png" width="640" alt="Jogo no computador"></details> |
| Montar a fórmula como no original, arrastando as operações para os espaços entre os números | A conta é uma faixa de blocos: os dígitos ficam fixos, e cada espaço entre dois blocos aceita um sinal. Durante o arraste, os espaços se abrem e se destacam. Um drop inválido não muda nada e explica o motivo. | [strip.dart](lib/features/game/domain/strip.dart), [strip_view.dart](lib/features/game/presentation/strip_view.dart), [operator_palette.dart](lib/features/game/presentation/operator_palette.dart) | <details><summary>ver tela</summary><img src="docs/img/jogo.png" width="300" alt="Conta montada na faixa"></details> |
| LaTeX com a divisão como `n/m`, sem `\frac` | A divisão sai como `a / b`, e os parênteses são só os necessários. Módulo, piso e teto usam `\lvert \rvert`, `\lfloor \rfloor` e `\lceil \rceil`. | [format.dart](lib/features/game/domain/format.dart), [formula_panel.dart](lib/features/game/presentation/formula_panel.dart) | <details><summary>ver tela</summary><img src="docs/img/resultado.png" width="300" alt="LaTeX da conta e da folha de resultado"></details> |
| Usar `isExprTrue` (opcional) | O arquivo do professor foi copiado sem alterações. Quando a conta usa só o que ele entende (sem módulo, piso, teto nem divisão não inteira) e fica dentro dos limites dele, o `isExprTrue` é quem decide se a igualdade é verdadeira. Nos outros casos, decide o avaliador do app. Um teste roda os dois avaliadores em todo o catálogo e compara os resultados. | [expression_compiler.dart](lib/features/game/domain/expression_compiler.dart), [compiler_check.dart](lib/features/game/domain/compiler_check.dart), [compiler_parity_test.dart](test/compiler_parity_test.dart) | |
| Login com e-mail e senha ou Google, pelo Firebase, na mesma tela que cria contas | A tela usa o `SignInScreen` do `firebase_ui_auth`, que tem o link **Inscrever-se** para criar a conta ali mesmo. A Google passa pelo fluxo do próprio pacote, com um botão no estilo do app. | [login_page.dart](lib/features/auth/login_page.dart) | <details><summary>ver tela</summary><img src="docs/img/login.png" width="300" alt="Tela de login"><img src="docs/img/desktop_login.png" width="640" alt="Tela de login no computador"></details> |
| Usar o app sem fazer login | **Continuar como convidado**, na tela de login, e o toque na capa entram com uma conta anônima do Firebase. O convidado pode criar a conta depois sem perder nada. | [guest.dart](lib/features/auth/guest.dart), [cover_page.dart](lib/features/cover/cover_page.dart) | <details><summary>ver tela</summary><img src="docs/img/capa.png" width="300" alt="Capa"></details> |
| Nomes da equipe na tela de login | O cartão **Equipe**, ao lado do formulário no computador e abaixo dele no celular. | [login_page.dart](lib/features/auth/login_page.dart) | <details><summary>ver tela</summary><img src="docs/img/login.png" width="300" alt="Cartão da equipe"></details> |
| Escolha do idioma por bandeiras na tela de login, com pelo menos 23 idiomas e um pacote de i18n | O botão com a bandeira atual abre uma grade com as 23 bandeiras e o nome de cada idioma escrito nele mesmo: folha no celular, diálogo no computador. São ar, bn, zh, de, en, fil, fr, hi, id, it, jv, ja, ko, ml, pnb (panjabi ocidental), pl, pt, ru, es, ta, tr, ur e vi, cada um com os 438 textos do app, gerados pelo `flutter gen-l10n` (`flutter_localizations` + `intl`). As bandeiras vêm do `country_flags`. | [bp_widgets.dart](lib/core/widgets/bp_widgets.dart), [lib/l10n/](lib/l10n/), [tool/l10n/](tool/l10n/), [gen_arb.py](tool/gen_arb.py) | <details><summary>ver tela</summary><img src="docs/img/idiomas.png" width="300" alt="Grade com as 23 bandeiras"></details> |
| Idiomas escritos da direita para a esquerda | Em árabe, urdu e panjabi ocidental, toda a interface espelha: barra, cartões, cabeçalhos e campos do login. A placa, a conta, o LaTeX, a paleta e a árvore continuam da esquerda para a direita, como se escreve matemática. | [game_page.dart](lib/features/game/presentation/game_page.dart), [l10n_fallback.dart](lib/core/l10n_fallback.dart) | <details><summary>ver tela</summary><img src="docs/img/login_ar.png" width="300" alt="Login em árabe"><img src="docs/img/jogo_ar.png" width="300" alt="Jogo em árabe"></details> |
| Botão de conta com o e-mail do usuário e a opção de sair | O avatar no topo das telas abre um menu com o nome, o e-mail e o provedor, **Ver perfil** e **Sair**. Para o convidado, o menu também tem **Criar conta**, e sair avisa que o progresso se perde. | [account_button.dart](lib/features/auth/account_button.dart), [guest.dart](lib/features/auth/guest.dart) | <details><summary>ver tela</summary><img src="docs/img/conta.png" width="300" alt="Menu da conta"></details> |
| Configurações de tema, tamanho e tipo da fonte e cor semente | Guia Aparência: Sistema, Claro ou Escuro; seis cores prontas e um seletor livre; cinco fontes; tamanho de 80% a 140%. | [settings_page.dart](lib/features/settings/settings_page.dart), [seed_color_dialog.dart](lib/features/settings/seed_color_dialog.dart), [app_theme.dart](lib/core/theme/app_theme.dart) | <details><summary>ver tela</summary><img src="docs/img/config_aparencia.png" width="480" alt="Guia Aparência"><img src="docs/img/cor_semente.png" width="480" alt="Seletor de cor semente"></details> |
| `flutter_riverpod` | O `GameController` (um `Notifier`) guarda a partida: a faixa, o cursor, o histórico para desfazer, o relógio, as dicas e a pausa. Outros providers cuidam de configurações, perfil, catálogo, Aventura e Desafios. | [game_controller.dart](lib/features/game/application/game_controller.dart), [settings_controller.dart](lib/features/settings/settings_controller.dart) | |
| `go_router` | Rotas declarativas com `StatefulShellRoute.indexedStack` e redirecionamento para o login quando não há usuário. | [router.dart](lib/core/router.dart) | |
| Uma animação | Ao verificar, os sinais saem da conta e voam de volta aos seus botões na paleta. Os espaços também se abrem durante o arraste, a folha de resultado sobe da base e a capa monta uma conta sozinha. | [fly_back_overlay.dart](lib/features/game/presentation/fly_back_overlay.dart), [strip_view.dart](lib/features/game/presentation/strip_view.dart), [cover_page.dart](lib/features/cover/cover_page.dart) | <details><summary>ver tela</summary><img src="docs/img/capa.png" width="300" alt="Capa animada"></details> |
| Ler o Firestore com `FutureBuilder` | Os `FutureBuilder` ficam no sorteio do número (que lê os resolvidos para não repetir), no histórico e no cumprimento da tela inicial. O indicador de progresso é o `hexagonDots` do `loading_animation_widget`. | [new_game_page.dart](lib/features/game/presentation/new_game_page.dart), [solved_page.dart](lib/features/history/solved_page.dart), [mode_page.dart](lib/features/setup/mode_page.dart), [firestore_repository.dart](lib/data/firestore_repository.dart) | <details><summary>ver tela</summary><img src="docs/img/resolvidos.png" width="480" alt="Histórico de resolvidos"></details> |
| Botão de ajuda | O último item da barra inferior abre a Ajuda por cima da tela, com as guias Jogar, Operadores e Pontos. O relógio pausa enquanto ela está aberta. | [app_shell.dart](lib/features/shell/app_shell.dart), [help_page.dart](lib/features/help/help_page.dart) | <details><summary>ver tela</summary><img src="docs/img/ajuda.png" width="300" alt="Ajuda"></details> |
| Adaptação a celular e web, responsiva | Abaixo de 600 px, tudo em uma coluna, e telas baixas rolam. De 600 a 1023 px, uma coluna centrada. A partir de 1024 px, a árvore vai para o painel lateral. Em celulares estreitos, de 320 px, o título encolhe para o número da placa caber inteiro. | [game_page.dart](lib/features/game/presentation/game_page.dart), [bp_widgets.dart](lib/core/widgets/bp_widgets.dart) | <details><summary>ver tela</summary><img src="docs/img/desktop_jogo.png" width="640" alt="Computador, tema claro"><img src="docs/img/desktop_jogo_escuro.png" width="640" alt="Computador, tema escuro"></details> |
| Código no GitHub e app publicado na web | Repositório no GitHub e app no Firebase Hosting, em <https://emplake.web.app>. | [firebase.json](firebase.json) | |
| Usabilidade | As mudanças do Trabalho 2 vieram da avaliação: a conta por extenso no lugar da árvore, o LaTeX sempre à vista, os parênteses em blocos separados e o RTL. Veja [as decisões de design](#decisões-de-design). | | <details><summary>ver tela</summary><img src="docs/img/erro.png" width="300" alt="Igualdade falsa, com os valores de cada lado"></details> |

## Trabalho 1: requisitos que continuam valendo

| Requisito | Como foi feito | Código |
|---|---|---|
| Níveis Fácil, Intermediário, Avançado e Difícil, cada um com os seus operadores | O enum `Level` define os sinais, o tempo e os pontos de cada nível. A paleta só mostra os sinais do nível, e o avaliador recusa os outros. | [level.dart](lib/features/game/domain/level.dart) |
| Base ⌊x⌋, teto ⌈x⌉ e módulo \|x\| | Unários calculados com frações exatas. Base e teto só existem no Fácil; o módulo existe em todos os níveis. | [evaluator.dart](lib/features/game/domain/evaluator.dart) |
| Divisão não inteira só no Fácil | Fora do Fácil, uma divisão com resto gera o erro `nonIntegerDivision`, com o sinal destacado na conta. | [evaluator.dart](lib/features/game/domain/evaluator.dart) |
| Precedência do original e o `=` em qualquer momento | A faixa é lida por um parser de descida recursiva com a precedência usual, e `^` associa à direita. O `=` pode ser o primeiro sinal colocado. | [strip.dart](lib/features/game/domain/strip.dart), [strip_test.dart](test/strip_test.dart) |
| Som opcional, desligado no começo | Os efeitos e a música começam desligados. O botão de som fica no topo das telas. | [sound_service.dart](lib/core/audio/sound_service.dart) |
| Barra inferior com `curved_navigation_bar` | Início, Resolvidos, Jogo, Configurações e, separada por um traço, a Ajuda. | [app_shell.dart](lib/features/shell/app_shell.dart) |
| Tema do dispositivo no início | O tema começa em **Sistema**. | [settings_controller.dart](lib/features/settings/settings_controller.dart) |
| Voltar à mesma página ao reabrir, com `SharedPreferences` | O router grava a última página, e a partida em andamento volta pausada, como estava. | [router.dart](lib/core/router.dart), [prefs.dart](lib/core/prefs.dart) |
| Conta e pontuação por usuário; números resolvidos fora do sorteio | `users/{uid}` guarda pontos, conquistas, sequência de dias e avatar, e `users/{uid}/solved` guarda os resolvidos. As regras do Firestore só deixam cada jogador ler e escrever os próprios dados. | [firestore_repository.dart](lib/data/firestore_repository.dart), [firestore.rules](firestore.rules) |
| Pular um número difícil | **Pular** (ou `Esc`) pergunta se o jogador quer ver uma solução. Se não quiser, nada é revelado. | [skip_dialog.dart](lib/features/game/presentation/skip_dialog.dart) |

## O que vai além do pedido

<p align="center">
  <img src="docs/img/tour.gif" width="300" alt="A placa do dia resolvida e compartilhável, o perfil com os dias seguidos e o criador de avatar">
</p>

- **Seis modos de jogo.** Aleatório e Específico, como no original, e mais quatro:
  - **Aventura:** as 150 placas numa trilha, do Fácil ao Difícil, com até 3 estrelas por fase. As 10
    primeiras fases não têm relógio.
  - **Desafios:** *Contra o relógio*, com 3 minutos para a partida inteira, e *Com restrição*, em que
    cada placa traz uma regra extra e o jogador tem 3 vidas.
  - **Placa do dia:** a mesma placa para todo mundo. Depois de jogar, aparece quanto tempo levou, a
    comparação com os outros jogadores e um resultado para compartilhar que não revela a solução.
  - **Educacional:** 12 lições, uma por operador, com uma placa montada passo a passo e outra para
    praticar.
- **Catálogo verificado.** Todas as placas têm solução conferida pelo motor do jogo, com a dificuldade
  calculada por um solver. No modo Específico, o solver diz em que níveis o número tem solução.
- **Dicas em escada.** A 1ª mostra onde vai o `=`, a 2ª mostra um sinal e o seu lugar, e a 3ª revela a
  solução. Cada dica reduz os pontos.
- **Valores em tempo real** dos dois lados do `=`. Quem joga sem eles ganha 25% a mais.
- **Árvore da conta** ao lado, só para leitura, para quem quer ver o que é calculado primeiro.
- **Conquistas, dias seguidos, avatar e tutorial da primeira partida.**
- **Acessibilidade:** rótulos para leitor de tela, opção de reduzir animações e controle completo pelo
  teclado no computador.

<details>
<summary>Mais telas</summary>

| Tutorial | Pular | Resultado |
|---|---|---|
| <img src="docs/img/tutorial.png" width="260" alt="Tutorial"> | <img src="docs/img/pular.png" width="260" alt="Diálogo de pular"> | <img src="docs/img/resultado.png" width="260" alt="Folha de resultado"> |

| Aventura | Desafios | Educacional |
|---|---|---|
| <img src="docs/img/aventura.png" width="260" alt="Aventura"> | <img src="docs/img/desafios.png" width="260" alt="Desafios"> | <img src="docs/img/licoes.png" width="260" alt="Lições"> |

| Avatar | Início no computador |
|---|---|
| <img src="docs/img/avatar.png" width="260" alt="Avatar"> | <img src="docs/img/desktop_inicio.png" width="480" alt="Início no computador"> |

</details>

## Decisões de design

### A conta por extenso, com a árvore ao lado

No Trabalho 1, a conta era uma árvore que crescia a partir dos dígitos. Ela mostrava bem a precedência,
mas a avaliação mostrou que quem chegava ao jogo não entendia o que fazer: a árvore não se parece com
nada que as pessoas já conhecem. No Trabalho 2, a conta voltou a ser uma linha, como no original e como
se escreve no papel, e a árvore virou um apoio. No computador há espaço para ela num painel lateral; no
celular, ela abre por um botão.

### LaTeX sempre visível

O LaTeX ficava atrás de um botão para poupar espaço no celular. Como a conta agora é uma linha, sobrou
espaço, e o LaTeX fica fixo logo abaixo dela, grande e com o contraste do tema. Os espaços vazios
aparecem como `□`, então a conta já se lê antes de estar completa.

### Parênteses em blocos separados

Um bloco `( )` único obrigava o jogador a escolher o trecho antes de colocá-lo, o que não combina com o
arraste. Com `(` e `)` separados, cada um vai para um espaço, como se escreve à mão. Módulo, piso e teto
seguem a mesma regra. Se um fica sem par, o botão Verificar diz qual falta fechar.

### 23 idiomas e escrita da direita para a esquerda

Os textos em português, inglês e espanhol ficam no [gen_arb.py](tool/gen_arb.py), e os outros 20
idiomas em [tool/l10n/](tool/l10n/), um arquivo por idioma. O gerador junta tudo nos ARB e avisa quando
falta um texto ou quando um texto perde um marcador como `{n}`. O javanês e o panjabi ocidental não
existem nas traduções prontas do Flutter, então usam as do indonésio e do urdu para os textos do
sistema, como os do seletor de data. Nas línguas da direita para a esquerda, os números e a matemática
continuam da esquerda para a direita.

### O login não é a primeira tela

Pedir conta antes da primeira partida faz muita gente desistir. Tocar na capa já entra como convidado,
e o app sugere criar a conta em momentos de valor, como a primeira conquista. A tela de login abre pelo
link **Já tem conta? Entrar** na capa, pelo **Sair** do menu da conta e direto em
<https://emplake.web.app/login>.

### Um catálogo em vez de números aleatórios

Muitos números de quatro dígitos não têm solução no Difícil. O jogo sorteia de um catálogo de 150
placas, todas com solução verificada. O catálogo está documentado, placa por placa, em
[docs/catalogo/](docs/catalogo/README.md).

### Fontes que combinam com o tema

O visual imita uma planta técnica, com grade, traços finos e letras de desenho técnico. As cinco fontes
oferecidas (IBM Plex Mono, JetBrains Mono, Space Mono, IBM Plex Sans e Space Grotesk) mantêm esse estilo.

### Flutter 3.50 e material_ui

O app roda no Flutter 3.50 (Dart 3.14). A migração para os pacotes `material_ui` e `cupertino_ui` foi
feita na branch `migra-flutter-3-50`, mas ficou fora da `main`: o `firebase_ui_auth`, exigido para o
login, ainda usa `package:flutter/material.dart`, e no 3.50 os widgets dele não encontrariam o tema nem
as traduções do app. A `main` segue com a biblioteca antiga, que só está descontinuada, até esses
pacotes migrarem.

## Mais documentação

| Documento | O que tem |
|---|---|
| [docs/desenvolvimento.md](docs/desenvolvimento.md) | Estrutura do código, configuração do Firebase, como rodar e publicar, textos e idiomas. |
| [docs/modos.md](docs/modos.md) | Regras e motivos da Aventura e dos Desafios. |
| [docs/catalogo/](docs/catalogo/README.md) | As 150 placas, cada uma com a solução, a dificuldade e as variantes do desafio Com restrição. |

## Créditos

O Emplake foi concebido pelo Prof. Walter A. Carnielli, que detém os direitos do jogo. Os efeitos
sonoros e a música foram sintetizados para este projeto.

O arquivo [expression_compiler.dart](lib/features/game/domain/expression_compiler.dart), com a função
`isExprTrue`, é do Prof. José Guimarães e vem do repositório
[joseoliv/emplake-expressions](https://github.com/joseoliv/emplake-expressions), sem alterações.

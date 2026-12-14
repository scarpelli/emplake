import 'package:emplake/features/game/application/game_controller.dart';
import 'package:emplake/features/game/domain/expr.dart';
import 'package:emplake/features/game/domain/strip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Tok tokOf(String s) => switch (s) {
  '+' => const Tok.binary(BinOp.add),
  '−' || '-' => const Tok.binary(BinOp.sub),
  '×' || '*' => const Tok.binary(BinOp.mul),
  '÷' || '/' => const Tok.binary(BinOp.div),
  '^' => const Tok.binary(BinOp.pow),
  '=' => const Tok.equals(),
  'neg' || '~' => const Tok.prefix(UnOp.neg),
  '√' => const Tok.prefix(UnOp.sqrt),
  '∛' => const Tok.prefix(UnOp.cbrt),
  '!' => const Tok.fact(),
  '(' => const Tok.open(Bracket.paren),
  ')' => const Tok.close(Bracket.paren),
  '|' => const Tok.open(Bracket.abs),
  '⌊' => const Tok.open(Bracket.floor),
  '⌋' => const Tok.close(Bracket.floor),
  '⌈' => const Tok.open(Bracket.ceil),
  '⌉' => const Tok.close(Bracket.ceil),
  _ => throw ArgumentError.value(s, 'sign'),
};

void typeStrip(ProviderContainer container, String spec) {
  final c = container.read(gameControllerProvider.notifier);
  var pos = 0;
  var digits = 0;
  for (final part in spec.split(' ').where((p) => p.isNotEmpty)) {
    final s = container.read(gameControllerProvider)!;
    if (int.tryParse(part) != null) {
      pos = s.strip.digitPosition(digits++) + 1;
      continue;
    }
    if (s.selection != SlotSelection(pos)) c.tapSlot(pos);
    if (!c.pick(tokOf(part))) throw StateError('could not place $part at $pos in ${s.strip}');
    pos++;
  }
}

int slotAfterDigit(ProviderContainer container, int digitIndex) =>
    container.read(gameControllerProvider)!.strip.digitPosition(digitIndex) + 1;

bool dropAtGap(ProviderContainer container, String sign, int gap) => container
    .read(gameControllerProvider.notifier)
    .drop(PaletteDrag(tokOf(sign)), slotAfterDigit(container, gap));

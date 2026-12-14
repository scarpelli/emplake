import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n_helpers.dart';
import '../../core/theme/blueprint.dart';
import '../../core/widgets/bp_widgets.dart';
import '../../data/firestore_repository.dart';
import '../avatar/avatar_page.dart';
import '../avatar/robot_avatar.dart';
import '../settings/settings_page.dart';
import 'guest.dart';

enum _AccountAction { profile, language, create, signOut }

class AccountButton extends ConsumerWidget {
  const AccountButton({super.key, this.size = 44});
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final bp = context.bp;
    final t = Theme.of(context).textTheme;
    final user = ref.watch(authStateProvider).value;
    if (user == null) return const SizedBox.shrink();
    final guest = isGuest(user);
    final isGoogle = user.providerData.any((p) => p.providerId == 'google.com');
    final name = guest ? l.guest : (user.displayName?.isNotEmpty == true ? user.displayName! : l.player);
    final email = user.email ?? '';
    final lang = Localizations.localeOf(context).languageCode;
    final detail = guest
        ? l.guestSubtitle
        : [if (email.isNotEmpty) email, isGoogle ? l.providerGoogle : l.providerEmail].join(' · ');

    PopupMenuItem<_AccountAction> item(_AccountAction value, IconData icon, String label) => PopupMenuItem(
      value: value,
      child: Row(children: [Icon(icon, size: 20), const SizedBox(width: 12), Text(label)]),
    );

    return PopupMenuButton<_AccountAction>(
      tooltip: l.accountTooltip,
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(side: BorderSide(color: bp.line)),
      color: bp.panel,
      onSelected: (a) => switch (a) {
        _AccountAction.profile => openPlayerSettings(context, ref),
        _AccountAction.language => showLanguagePicker(context),
        _AccountAction.create => showLinkAccountDialog(context),
        _AccountAction.signOut => signOutFlow(context, ref),
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          enabled: false,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 260),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: t.titleSmall?.copyWith(fontWeight: FontWeight.w600, color: bp.ink),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: t.bodySmall?.copyWith(color: bp.muted),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        const PopupMenuDivider(),
        item(_AccountAction.profile, Icons.person_outline, l.accountProfile),
        PopupMenuItem(
          value: _AccountAction.language,
          child: Row(
            children: [
              LanguageFlag(lang, width: 20, height: 14),
              const SizedBox(width: 12),
              Text(LanguageFlag.nativeName(lang)),
            ],
          ),
        ),
        if (guest) item(_AccountAction.create, Icons.person_add_alt, l.guestCreateAccount),
        item(_AccountAction.signOut, Icons.logout, l.signOut),
      ],
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(border: Border.all(color: bp.line)),
        alignment: Alignment.center,
        child: RobotAvatarView(ref.watch(playerAvatarProvider), size: size - 14, semanticLabel: l.accountTooltip),
      ),
    );
  }
}

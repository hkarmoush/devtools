// Copyright 2026 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file or at https://developers.google.com/open-source/licenses/bsd.

import 'dart:async';

import 'package:devtools_app_shared/ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/analytics/analytics.dart' as ga;
import '../../shared/analytics/constants.dart' as gac;
import '../../shared/config_specific/host_platform/host_platform.dart';
import '../../shared/framework/screen.dart';
import '../../shared/primitives/utils.dart';
import '../../shared/ui/common_widgets.dart';

/// A dialog that lists the keyboard shortcuts of a DevTools screen.
class KeyboardShortcutsDialog extends StatelessWidget {
  const KeyboardShortcutsDialog({super.key, required this.descriptions});

  /// The shortcuts to list, as given by
  /// [ShortcutsConfiguration.descriptions].
  final Map<LogicalKeySet, String> descriptions;

  @override
  Widget build(BuildContext context) {
    final isMacOS = HostPlatform.instance.isMacOS;
    return DevToolsDialog(
      title: const DialogTitleText('Keyboard shortcuts'),
      content: Table(
        defaultColumnWidth: const IntrinsicColumnWidth(),
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: [
          for (final MapEntry(key: keySet, value: description)
              in descriptions.entries)
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    right: defaultSpacing,
                    bottom: denseSpacing,
                  ),
                  child: Text(
                    keySet.describeKeys(isMacOS: isMacOS),
                    style: Theme.of(context).fixedFontStyle,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: denseSpacing),
                  child: Text(description),
                ),
              ],
            ),
        ],
      ),
      actions: const [DialogCloseButton()],
    );
  }
}

/// A footer action that opens a [KeyboardShortcutsDialog] listing the
/// shortcuts of the current screen.
class OpenKeyboardShortcutsAction extends ScaffoldAction {
  OpenKeyboardShortcutsAction({
    super.key,
    super.color,
    required Screen screen,
    required Map<LogicalKeySet, String> descriptions,
  }) : super(
         icon: Icons.keyboard_outlined,
         tooltip: 'Keyboard shortcuts',
         onPressed: (context) {
           ga.select(screen.screenId, gac.keyboardShortcutsDialog);
           unawaited(
             showDialog(
               context: context,
               builder: (context) =>
                   KeyboardShortcutsDialog(descriptions: descriptions),
             ),
           );
         },
       );
}

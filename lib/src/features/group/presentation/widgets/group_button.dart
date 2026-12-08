import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';

class GroupButton extends StatelessWidget {
  const GroupButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseButton(
      label: context.l10n.myGroup,
      onPressed: () => context.push(AppRoutes.group),
    );
  }
}

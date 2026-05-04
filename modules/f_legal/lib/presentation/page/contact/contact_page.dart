import 'package:design_system/presentation/widgets/webview/webview_page.dart';
import 'package:f_legal/generated/l10n.dart';
import 'package:f_legal/presentation/page/contact/cubit/contact_cubit.dart';
import 'package:f_legal/presentation/page/contact/cubit/contact_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ContactPage extends HookWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ContactCubit cubit = useBloc<ContactCubit>();
    final ContactState state = useBlocBuilder(cubit);

    return WebViewPage(
      title: FLegalStrings.of(context).contact_title,
      url: state.contactUrl!,
    );
  }
}

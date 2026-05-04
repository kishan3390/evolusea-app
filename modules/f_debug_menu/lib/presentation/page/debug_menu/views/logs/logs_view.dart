import 'dart:convert';

import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/views/logs/widgets/buffer_log_tree.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:share_plus/share_plus.dart';

class LogsView extends HookWidget {
  const LogsView({super.key});

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<List<String>> logs = useState<List<String>>(<String>[]);
    final BufferLogTree bufferLogTree = BufferLogTree();

    useListenable(bufferLogTree);
    logs.value = bufferLogTree.getLogs();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Logs',
                  style: context.typography.bodyMedium,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () async {
                  final ShareParams params = ShareParams(
                    files: <XFile>[XFile.fromData(utf8.encode(logs.value.toString()), mimeType: 'text/plain')],
                    fileNameOverrides: <String>['debug_logs.txt'],
                  );

                  await SharePlus.instance.share(params);
                },
              ),
            ],
          ),
          SizedBox(height: context.spacing.m),
          Expanded(
            child: ListView.builder(
              itemCount: logs.value.length,
              itemBuilder: (BuildContext context, int index) => Text(
                logs.value[index],
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

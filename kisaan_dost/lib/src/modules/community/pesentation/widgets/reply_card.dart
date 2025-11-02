import 'package:flutter/material.dart';
import 'package:kisaan_dost/src/modules/community/domain/entities/reply.dart';

class ReplyCard extends StatelessWidget {
  final Reply reply;
  const ReplyCard({Key? key, required this.reply}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(reply.content),
      subtitle: Text('صارف: ${reply.userId}'),
    );
  }
}

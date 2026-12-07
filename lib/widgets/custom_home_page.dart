import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final VoidCallback onDelete;

  const new({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: ListTile(
        title: Text(title),
        subtitle: Column(
          mainAxisSize: .min,
          children: [Text(description), Text(date)],
        ),
        trailing: IconButton(onPressed: onDelete, icon: Icon(Icons.delete)),
      ),
    );
  }
}

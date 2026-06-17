import 'package:flutter/material.dart';

class AddWordSheet extends StatefulWidget {
  final Function(
    String,
    String,
    String,
  ) onSave;

  const AddWordSheet({
    super.key,
    required this.onSave,
  });

  @override
  State<AddWordSheet> createState() =>
      _AddWordSheetState();
}

class _AddWordSheetState
    extends State<AddWordSheet> {
  final wordController =
      TextEditingController();

  final meaningController =
      TextEditingController();

  final translationController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom:
            MediaQuery.of(context)
                .viewInsets
                .bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Add Word",
            style: TextStyle(
              fontSize: 20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          TextField(
            controller: wordController,
            decoration:
                const InputDecoration(
              labelText: "Word",
            ),
          ),

          const SizedBox(height: 12),

          TextField(
            controller:
                meaningController,
            decoration:
                const InputDecoration(
              labelText: "Meaning",
            ),
          ),

          const SizedBox(height: 12),

          TextField(
            controller:
                translationController,
            decoration:
                const InputDecoration(
              labelText: "Translation",
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              widget.onSave(
                wordController.text,
                meaningController.text,
                translationController.text,
              );

              Navigator.pop(context);
            },
            child: const Text(
              "Save",
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
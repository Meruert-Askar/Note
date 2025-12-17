import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/controllers/note.dart';
import '../../core/controllers/auth_controller.dart';
import '../styles/colors.dart';
import '../styles/text_styles.dart';
import '../widgets/icon_button.dart';
import '../widgets/note_tile.dart';
import 'add_note_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final NoteController _notesController = Get.put(NoteController());
  final AuthController _authController = Get.find<AuthController>();

  final _tileTypes = [
    TileType.Square,
    TileType.HorRect,
    TileType.VerRect,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(12.0),
        child: FloatingActionButton(
          backgroundColor: const Color(0xFFFFFFFF),
          onPressed: () {
            Get.to(
              const AddNotePage(),
              transition: Transition.downToUp,
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            _appBar(),
            const SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Obx(() {
                  final notes = _notesController.noteList;

                  if (notes.isEmpty) {
                    return Center(
                      child: Text("Empty", style: titleTextStyle),
                    );
                  }

                  return GridView.builder(
                    itemCount: notes.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      return NoteTile(
                        index: index,
                        note: notes[index],
                        tileType: _tileTypes[index % _tileTypes.length],
                      );
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _appBar() {
    return Container(
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Notes",
            style: titleTextStyle.copyWith(fontSize: 32),
          ),
          Row(
            children: [
              const SizedBox(width: 8),
              MyIconButton(
                onTap: () {
                  _authController.logout();
                },
                icon: Icons.logout,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

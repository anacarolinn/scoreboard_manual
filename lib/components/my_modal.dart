import 'package:flutter/material.dart';
import 'package:scoreboard_manual/core/app_colors.dart';

class MyModal extends StatelessWidget {
  final VoidCallback subtrairDireita;
  final VoidCallback subtrairEsquerda;
  final VoidCallback somarEsquerda;
  final VoidCallback somarDireita;
  final VoidCallback zerar;
  const MyModal({
    super.key,
    required this.subtrairDireita,
    required this.subtrairEsquerda,
    required this.somarEsquerda,
    required this.somarDireita,
    required this.zerar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: subtrairEsquerda,
                  label: Icon(Icons.remove, size: 22),
                ),
                SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: somarEsquerda,
                  label: Icon(Icons.add, size: 22),
                ),
              ],
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: zerar,
                  child: Text("Zerar", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: subtrairDireita,
                  label: Icon(Icons.remove, size: 22),
                ),
                SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: somarDireita,
                  label: Icon(Icons.add, size: 22),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

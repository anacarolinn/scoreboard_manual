import 'package:flutter/material.dart';
import 'package:scoreboard_manual/components/my_text.dart';
import 'package:scoreboard_manual/core/app_colors.dart';
import './scoreboard_view_model.dart';

class ScoreboardView extends ScoreboardViewModel {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: GestureDetector(
        onDoubleTap: abrirModal,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyText(
                      text: contarEsquerda.toString().padLeft(2, '0'),
                      size: 284,
                      color: AppColors.secondaryColor,
                    ),
                    SizedBox(width: 8),
                    MyText(text: 'X', size: 100, color: AppColors.primaryColor),
                    SizedBox(width: 8),
                    MyText(
                      text: contarDireita.toString().padLeft(2, '0'),
                      size: 284,
                      color: AppColors.secondaryColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:scoreboard_manual/components/my_modal.dart';
import 'package:volume_controller/volume_controller.dart';
import './scoreboard.dart';
import 'package:flutter/services.dart';

abstract class ScoreboardViewModel extends State<Scoreboard> {
  int contarDireita = 0;
  int contarEsquerda = 0;

  static const platform = MethodChannel('volume_buttons');
  double? volumeInicial;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();

    _listenVolumeButtons();
  }

  @override
  void dispose() {
    VolumeController.instance.removeListener();
    super.dispose();
  }

  void somarDireita() {
    setState(() {
      contarDireita++;
    });
  }

  void subtrairDireita() {
    if (contarDireita > 0) {
      setState(() {
        contarDireita--;
      });
    }
  }

  void somarEsquerda() {
    setState(() {
      contarEsquerda++;
    });
  }

  void subtrairEsquerda() {
    if (contarEsquerda > 0) {
      setState(() {
        contarEsquerda--;
      });
    }
  }

  void zerar() {
    setState(() {
      contarDireita = 0;
      contarEsquerda = 0;
    });
  }

  void _listenVolumeButtons() {
    platform.setMethodCallHandler((call) async {
      if (call.method == "volume_up") {
        somarDireita();
      } else if (call.method == "volume_down") {
        somarEsquerda();
      }
    });
  }

  Future<void> setandoBotoesVolume() async {
    // força um volume intermediário
    await VolumeController.instance.setVolume(0.5);
    volumeInicial = 0.5;

    VolumeController.instance.showSystemUI = false;

    VolumeController.instance.addListener((volume) async {
      if (_isProcessing) return;
      _isProcessing = true;

      if (volume > volumeInicial!) {
        somarDireita();
      } else if (volume < volumeInicial!) {
        somarEsquerda();
      }

      // reseta pro valor fixo
      await VolumeController.instance.setVolume(volumeInicial!);

      await Future.delayed(const Duration(milliseconds: 250));
      _isProcessing = false;
    });
  }

  void abrirModal() {
    showModalBottomSheet(
      context: context,

      isScrollControlled: true,
      backgroundColor: Colors.transparent, // importante
      builder: (context) => MyModal(
        subtrairDireita: subtrairDireita,
        subtrairEsquerda: subtrairEsquerda,
        somarEsquerda: somarEsquerda,
        somarDireita: somarDireita,
        zerar: zerar,
      ),
      // constraints: const BoxConstraints(maxWidth: double.infinity),
    );
  }
}

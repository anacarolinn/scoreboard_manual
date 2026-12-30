import 'package:flutter/material.dart';
import './scoreboard_view.dart';

class Scoreboard extends StatefulWidget {
  static const route = '/scoreboard/';

  const Scoreboard({super.key});

  @override
  ScoreboardView createState() => ScoreboardView();
}

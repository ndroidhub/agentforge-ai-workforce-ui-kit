import 'package:flutter/material.dart';
import '../../data/agentforge_data.dart';
import '../../widgets/agentforge_aaa_engine.dart';

Widget buildMobileBatch03Screen(int id) {
  final idx = (id - 101).clamp(0, AgentForgeData.batch03Screens.length - 1);
  return ForgeAaaMobileScreen(meta: AgentForgeData.batch03Screens[idx]);
}

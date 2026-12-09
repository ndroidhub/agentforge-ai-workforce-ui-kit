import 'package:flutter/material.dart';
import '../../data/agentforge_data.dart';
import '../../widgets/agentforge_aaa_engine.dart';

Widget buildMobileBatch02Screen(int id) {
  final idx = (id - 51).clamp(0, AgentForgeData.batch02Screens.length - 1);
  return ForgeAaaMobileScreen(meta: AgentForgeData.batch02Screens[idx]);
}

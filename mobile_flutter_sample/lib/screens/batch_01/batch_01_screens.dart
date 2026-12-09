import 'package:flutter/material.dart';
import '../../data/agentforge_data.dart';
import '../../widgets/agentforge_aaa_engine.dart';
import 'screens_001_010.dart';

Widget buildMobileBatch01Screen(int id) {
  switch (id) {
    case 1: return const Screen001();
    case 2: return const Screen002();
    case 3: return const Screen003();
    case 4: return const Screen004();
    case 5: return const Screen005();
    case 6: return const Screen006();
    case 7: return const Screen007();
    case 8: return const Screen008();
    case 9: return const Screen009();
    case 10: return const Screen010();
    default:
      final idx = (id - 1).clamp(0, AgentForgeData.batch01Screens.length - 1);
      return ForgeAaaMobileScreen(meta: AgentForgeData.batch01Screens[idx]);
  }
}

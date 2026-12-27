import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:recoveriq/app.dart';
import 'package:recoveriq/core/database/isar_service.dart';
import 'package:recoveriq/core/network/supabase_client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await IsarService.initialize();
  await initSupabase();
  runApp(const ProviderScope(child: RecoverIQApp()));
}

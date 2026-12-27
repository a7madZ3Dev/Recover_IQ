import 'package:supabase_flutter/supabase_flutter.dart';

/// Provides the singleton [SupabaseClient] initialised from --dart-define vars.
SupabaseClient get supabaseClient => Supabase.instance.client;

/// Call once in main() before runApp.
Future<void> initSupabase() async {
  const url = String.fromEnvironment('SUPABASE_URL');
  const anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  await Supabase.initialize(url: url, anonKey: anonKey);
}

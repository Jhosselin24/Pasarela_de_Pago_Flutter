import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pages/productos_page.dart';
import 'utils/neon_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
  url: 'https://ghyexoljgghutsbrwbua.supabase.co',
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdoeWV4b2xqZ2dodXRzYnJ3YnVhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgxNzQ3NjgsImV4cCI6MjA5Mzc1MDc2OH0.yt1hr2PJwMSzKngTs_sWI0likmbdRVPIYdV4y8uPLkc',
  );


  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const NeonPayApp());
}

class NeonPayApp extends StatelessWidget {
  const NeonPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NeonPay',
      debugShowCheckedModeBanner: false,
      theme: NeonTheme.theme,
      home: const ProductosPage(),
    );
  }
}
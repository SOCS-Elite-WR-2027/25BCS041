// CalmCampus app root (skeleton - implemented in M1).
import 'package:material_ui/material_ui.dart';

class CalmCampusApp extends StatelessWidget {
  const CalmCampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalmCampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const Scaffold(
        body: Center(child: Text('CalmCampus')),
      ),
    );
  }
}

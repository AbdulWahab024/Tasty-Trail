import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tasty_trail/Utils/constants/theme.dart';
import 'package:tasty_trail/Utils/routes/routes.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/firebase_options.dart';
import 'package:provider/provider.dart';
import 'package:tasty_trail/view_model/home_view_model.dart';

void main() async{
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
      ChangeNotifierProvider(create: (_) => HomeViewModel()),
    ],
      child: ScreenUtilInit(
          designSize: Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Tasty Trail',
              initialRoute: RoutesName.firstView,
              onGenerateRoute: Routes.generateRoute,
            );
          }
      ),
    );
  }
}


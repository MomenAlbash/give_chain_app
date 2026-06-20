import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:give_chain_app/core/router/app_router.dart';

class GiveChainApp extends StatelessWidget {
  const GiveChainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690), 
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Give Chain App',
        routerConfig: AppRouter.router,
        theme: ThemeData(
          primarySwatch: Colors.blue,
      ),
      ),
    );

  }
}

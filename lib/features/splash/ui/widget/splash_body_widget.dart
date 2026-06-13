import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:give_chain_app/core/router/app_router.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:go_router/go_router.dart';

class SplashBodyWidget extends StatefulWidget {
  const SplashBodyWidget({super.key});

  @override
  State<SplashBodyWidget> createState() => _SplashBodyWidgetState();
}

class _SplashBodyWidgetState extends State<SplashBodyWidget> {
  @override
  void initState() {
    
    Future.delayed(const Duration(seconds: 2), () {
      GoRouter.of(context).pushReplacement(Routes.welcomeScreen);
    });
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child:Column(
        children: [

          Container(

            height: 128,
            width: 128,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: Image.asset('assets/images/splash.png'),
          ),
          SizedBox(height: 32.h,),
          Text('GiveChain', style: AppTextStyles.font48GreenBold),
          SizedBox(height: 16.h,),
          Text('بوابتك للعطاء الموثوق والشفافية التامة', style: AppTextStyles.font14GrayRegular),
        ],
      )
      , 
    );
  }
}
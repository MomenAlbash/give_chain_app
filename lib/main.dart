import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/Simple_bloc_observer.dart';
import 'package:give_chain_app/core/helper/local/cached_helper.dart';
import 'package:give_chain_app/core/helper/network_helper/api.dart';
import 'package:give_chain_app/give-chain-app.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer=SimpleBlocObserver();
  await CacheHelper.init();
  Api.init();


  runApp(const GiveChainApp());
}


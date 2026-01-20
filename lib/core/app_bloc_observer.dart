import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/utiles/app_logger.dart';

class AppBlocObserver extends BlocObserver {

 @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    AppLogger.i("${bloc.runtimeType} onCreate");
  }
}
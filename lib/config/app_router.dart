import 'package:aditya_crypto/features/home/presentation/screen/home_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {

  GoRouter get appRouter => GoRouter(
      initialLocation: '/home_screen',
      routes: [
        GoRoute(
            path: '/home_screen',
            builder: (context, state){
              return const HomeScreen();
            }
        )
      ]
  );

}
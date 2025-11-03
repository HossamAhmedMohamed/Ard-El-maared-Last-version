import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/repository/wish_list_repository.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/get_wish_list_cubit/get_wish_list_cubit.dart';
import 'package:ardualmuearid/generated/l10n.dart';
import 'package:ardualmuearid/routing/router_generator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArdualmuearidApp extends StatelessWidget {
  const ArdualmuearidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWishListCubit(sl<WishListRepository>()),

      child: ScreenUtilInit(
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.noScaling),
            child: child!,
          );
        },
        designSize: const Size(390, 844),
        minTextAdapt: true,
        child: MaterialApp.router(
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.noScaling),
              child: child!,
            );
          },
          routerConfig: RouterGenerator.mainRouting,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          locale: const Locale('ar'),
          title: 'Ardualmuearid',
          theme: ThemeData(),
        ),
      ),
    );
  }
}

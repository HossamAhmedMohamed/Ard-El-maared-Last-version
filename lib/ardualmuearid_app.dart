import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/get_merchant_products_cubit/get_merchant_products_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/merchant_single_product_cubit/merchant_single_product_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/repository/wish_list_repository.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/get_wish_list_cubit/get_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/profile/data/repository/profile_repository.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/logic/cubit/get_profile_cubit/get_profile_cubit.dart';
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
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GetWishListCubit(sl<WishListRepository>()),
        ),
        BlocProvider(
          create: (context) => GetCartItemsCubit(sl<CartRepository>()),
        ),

        BlocProvider(
          create: (context) => GetProfileCubit(sl<ProfileRepository>()),
        ),

          BlocProvider(
              create: (context) =>
                  GetMerchantProductsCubit(sl<ProductMerchantRepository>()),
            ),

              BlocProvider(
                create: (context) =>
                    MerchantSingleProductCubit(sl<ProductMerchantRepository>()),
              ),
      ],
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

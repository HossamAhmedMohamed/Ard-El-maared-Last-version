import 'package:ardualmuearid/config/widgets/merchant_selecting_from_bottom_navbar.dart';
import 'package:ardualmuearid/config/widgets/promoter_selecting_from_bottom_nav_bar.dart';
import 'package:ardualmuearid/config/widgets/selecting_from_bottom_navbar.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/delivery_company_features/auth_delivery/presentation/screens/delivery_register_first.dart';
import 'package:ardualmuearid/features/delivery_company_features/auth_delivery/presentation/screens/delivery_register_second.dart';
import 'package:ardualmuearid/features/delivery_company_features/auth_delivery/presentation/screens/pending_register_screen.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/screens/all_order_tracking_screen.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/screens/all_orders_delivery_screen.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/screens/home_delivery_screen.dart';
import 'package:ardualmuearid/features/delivery_company_features/on_boarding_delivery/presentation/screens/delivery_on_boarding.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/repository/merchant_auth_repo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/create_store_cubit/create_store_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/get_shipping_compaines_cubit/get_shipping_compaines_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/register_cubit/merchant_register_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/setup_merchant_banking_info_cubit/setup_merchant_banking_info_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/setup_merchant_social_media_cubit/setup_merchant_social_media_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/screens/choose_delivery_company_screen.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/screens/merchant_images_and_social_media.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/screens/pending_register_screen.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/screens/store_trial.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/screens/home_merchant_screen.dart';
import 'package:ardualmuearid/features/merchant_features/notification_merchant/presentation/screens/merchant_notification_screen.dart';
import 'package:ardualmuearid/features/merchant_features/orders_merchant/presentation/screens/order_details_merchant.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/create_merchant_product_cubit/create_merchant_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/delete_merchant_product_cubit/delete_merchant_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/get_merchant_products_cubit/get_merchant_products_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/merchant_single_product_cubit/merchant_single_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/update_merchant_product_cubit/update_merchant_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/screens/add_merchant_product_screen.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/screens/edit_merchant_product_screen.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/screens/merchant_product_details_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/data/repository/auth_promoter_repository.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/presentation/logic/cubit/promoter_register_cubit/promoter_register_cubit.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/presentation/screens/pending_promoter_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/presentation/screens/promoter_register_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/home_promoter/presentation/screens/promoter_product_details.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/on_boarding_promoter/presentation/screens/promoter_on_boarding.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/platforms_promoter/presentation/screens/promoter_platform_details_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/repository/tarweej_promoter_repository.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/logic/get_promoted_products_cubit/get_promoted_products_cubit.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/logic/promoter_tarweej_product_cubit/promoter_tarwwj_product_cubit.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/screens/create_code_for_promoting_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/screens/earning_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/screens/platform_for_promoting_sharing.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/screens/product_for_promoting_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/screens/promoted_platforms.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/screens/promoted_products.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/models/advertisements_model/ads_model.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/repository/advertisements_repository.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/logic/cubit/add_ad_cubit/add_ad_cubit.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/logic/cubit/get_ads_cubit/get_advertisements_cubit.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/add_advertisement_first_screen.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/add_advertisement_second_screen.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/add_advertisement_third_screen.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/ads_success_screen.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/advertisement_category_if_product.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/advertisement_payment_types_model.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/advertisements_details_screen.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/advertisements_views_screen.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/models/get_auction_model.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/repository/auctions_repository.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/logic/cubit/get_auctions_cubit.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/screens/auction_screen.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/screens/merchant_register_first.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/screens/merchant_create_store.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/screens/merchant_banking_info.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/screens/newer_auction_details.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/repository/forget_password_user_repo.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/logic/cubit/forget_pass_cubit/forget_password_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/logic/cubit/reset_pass_cubit/reset_password_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/logic/cubit/verify_code_cubit/verify_code_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/screens/forget_password_screen.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/screens/reset_password_screen.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/screens/success_reset_password_screen.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/screens/verify_code_screen.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/repository/login_and_register_repo.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/logic/cubit/login_cubit/login_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/logic/cubit/register_cubit/register_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/screens/buyer_register_screen.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/screens/login.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/add_to_cart_cubit/add_to_cart_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/cart_items_total_and_count_cubit/cart_items_total_and_count_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/create_order_cubit/create_order_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/remove_from_cart_cubit/remove_from_cart_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/update_cart_quantity_cubit/update_cart_quantity_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/screens/cart_screen.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/screens/check_out_screen.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/screens/shipping_address_screen.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/screens/successfully_checkout_screen.dart';
import 'package:ardualmuearid/features/user_features/categories/data/repository/categories_repository.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/products_by_category_cubit/products_by_category_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/rea_estates_details_cubit/real_estates_details_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/real_estates_cubit/real_estates_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/sub_categories_cubit/sub_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/toggle_between_sub_categories_cubit/toggle_between_sub_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/screens/categories_screen.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/screens/products_by_category_screen.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/screens/real_estate_category_screen.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/screens/real_state_details_screen.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/screens/real_state_filter_screen.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_and_answers_model/user_answer_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/repository/competitions_repository.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/logic/competitions_cubit/competitions_cubit.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/screens/about_competitions_screen.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/screens/competitions_questions.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/screens/competitions_result.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/screens/competitions_screen.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/screens/right_answer_screen.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/repository/wish_list_repository.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/remove_from_wish_list_cubit/remove_from_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/screens/favourite_screen.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/add_or_remove_or_check_wish_list_cubit/add_or_remove_from_wishlist_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_brands_cubit/home_brands_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_categories_cubit/home_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_products_cubit/products_home_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/product_by_id_cubit/product_by_id_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/screens/product_details.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/screens/show_all_brands.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/screens/show_all_products.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/screens/show_single_brand.dart';
import 'package:ardualmuearid/features/user_features/magazine/presentation/screens/magazine.dart';
import 'package:ardualmuearid/features/user_features/notifications/presentation/screens/notification_screen.dart';
import 'package:ardualmuearid/features/merchant_features/on_boarding_merchant/presentation/screens/merchant_on_boarding.dart';
import 'package:ardualmuearid/features/user_features/on_boarding/presentation/screens/on_boarding_screen.dart';
import 'package:ardualmuearid/features/user_features/on_boarding/presentation/screens/selecting_role.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/orders_response_model/order_response_model.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/screens/order_details.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/screens/orders_screen.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/screens/chat_screen.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/screens/map_screen_with_platforms.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/screens/platform_details_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/data/repository/profile_repository.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/logic/cubit/update_profile_cubit/update_profile_cubit.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/logic/cubit/upload_profile_photo_cubit/upload_profile_photo_cubit.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/common_questions_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/currencies_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/document_rules_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/edit_personal_information_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/personal_info_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/privacy_policy_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/profile_screen.dart';
import 'package:ardualmuearid/features/user_features/searching/data/repository/search_repository.dart';
import 'package:ardualmuearid/features/user_features/searching/presentation/logic/cubit/search_estates_cubit/search_estates_cubit.dart';
import 'package:ardualmuearid/features/user_features/searching/presentation/logic/cubit/search_products_cubit/search_products_cubit.dart';
import 'package:ardualmuearid/features/user_features/searching/presentation/screens/search_estates_screen.dart';
import 'package:ardualmuearid/features/user_features/searching/presentation/screens/search_products_screen.dart';
import 'package:ardualmuearid/features/user_features/wallet/presentation/screens/wallet_screen.dart';
import 'package:ardualmuearid/main_production.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class RouterGenerator {
  static GoRouter mainRouting = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: isLoggedInUser
        ? AppRouter.selectingFromBottomNavBar
        : AppRouter.onBoading,
    errorBuilder: (context, state) {
      return Scaffold(body: Center(child: Text(state.error.toString())));
    },
    routes: [
      GoRoute(
        path: AppRouter.onBoading,
        name: AppRouter.onBoading,
        builder: (context, state) => const OnBoardingScreen(),
      ),

      GoRoute(
        path: AppRouter.selectingRole,
        name: AppRouter.selectingRole,
        builder: (context, state) => const SelectingRoleScreen(),
      ),

      GoRoute(
        path: AppRouter.buyerRegister,
        name: AppRouter.buyerRegister,
        builder: (context, state) => BlocProvider(
          create: (context) => RegisterCubit(sl<LoginAndRegisterRepo>()),
          child: const BuyerRegisterScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.login,
        name: AppRouter.login,
        builder: (context, state) => BlocProvider(
          create: (context) => LoginCubit(sl<LoginAndRegisterRepo>()),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRouter.forgetPassword,
        name: AppRouter.forgetPassword,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              ForgetPasswordCubit(sl<ForgetPasswordUserRepository>()),
          child: const ForgtePasswordScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.verifyCode,
        name: AppRouter.verifyCode,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              VerifyCodeCubit(sl<ForgetPasswordUserRepository>()),
          child: const VerifyCodeScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.resetPassword,
        name: AppRouter.resetPassword,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              ResetPasswordCubit(sl<ForgetPasswordUserRepository>()),
          child: const ResetPasswordScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.successResetPassword,
        name: AppRouter.successResetPassword,
        builder: (context, state) => const SuccessResetPasswordScreen(),
      ),

      GoRoute(
        path: AppRouter.privacyPolicyScreen,
        name: AppRouter.privacyPolicyScreen,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),

      GoRoute(
        path: AppRouter.advertisementsViews,
        name: AppRouter.advertisementsViews,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              GetAdvertisementsCubit(sl<AdvertisementsRepository>()),
          child: const AdvertisementsViewsScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.advertisementCategoryIfProduct,
        name: AppRouter.advertisementCategoryIfProduct,
        builder: (context, state) => const AdvertisementCategoryIfProduct(),
      ),

      GoRoute(
        path: AppRouter.advertisementsViewsDetails,
        name: AppRouter.advertisementsViewsDetails,
        builder: (context, state) {
          final extra = state.extra as AdvertisementsModel;
          return AdvertisementsDetailsScreen(ad: extra);
        },
      ),

      GoRoute(
        path: AppRouter.competitionsScreen,
        name: AppRouter.competitionsScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => CompetitionsCubit(sl<CompetitionsRepository>()),
          child: const CompetitionsScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.aboutCompetitionsScreen,
        name: AppRouter.aboutCompetitionsScreen,
        builder: (context, state) {
          final extra = state.extra as CompetitionsResponseModel;
          return AboutCompetitionsScreen(competition: extra);
        },
      ),

      GoRoute(
        path: AppRouter.competitionsQuestions,
        name: AppRouter.competitionsQuestions,
        builder: (context, state) {
          final extra = state.extra as CompetitionsResponseModel;
          return CompetitionsQuestions(competition: extra);
        },
      ),

      GoRoute(
        path: AppRouter.competitionsResult,
        name: AppRouter.competitionsResult,
        builder: (context, state) {
          final extra = state.extra as CompetitionResultModel;
          return CompetitionResultView(result: extra);
        },
      ),

      GoRoute(
        path: AppRouter.rightQuestion,
        name: AppRouter.rightQuestion,
        builder: (context, state) => const RightAnswerScreen(),
      ),

      GoRoute(
        path: AppRouter.merchantOnBoarding,
        name: AppRouter.merchantOnBoarding,
        builder: (context, state) => const MerchantOnBoarding(),
      ),

      GoRoute(
        path: AppRouter.merchantRegisterFirstPage,
        name: AppRouter.merchantRegisterFirstPage,
        builder: (context, state) => const MerchantRegisterFirstPage(),
      ),

      GoRoute(
        path: AppRouter.merchantCreateStore,
        name: AppRouter.merchantCreateStore,
        builder: (context, state) => BlocProvider(
          create: (context) => CreateStoreCubit(sl<MerchantAuthRepo>()),
          child: const MerchantCreateStore(),
        ),
      ),

      GoRoute(
        path: AppRouter.merchantBankingInfo,
        name: AppRouter.merchantBankingInfo,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              SetupMerchantBankingInfoCubit(sl<MerchantAuthRepo>()),
          child: const MerchantBankingInfo(),
        ),
      ),

      GoRoute(
        path: AppRouter.profileScreen,
        name: AppRouter.profileScreen,
        builder: (context, state) => const ProfileScreen(),
      ),

        GoRoute(
        path: AppRouter.categories,
        name: AppRouter.categories,
        builder: (context, state) => const CategoriesScreen(),
      ),

        GoRoute(
        path: AppRouter.stores,
        name: AppRouter.stores,
        builder: (context, state) => const MapScreenWithPlatforms(),
      ),

        GoRoute(
        path: AppRouter.wallet,
        name: AppRouter.wallet,
        builder: (context, state) => const WalletScreen(),
      ),

        GoRoute(
        path: AppRouter.magazine,
        name: AppRouter.magazine,
        builder: (context, state) => const MagazineScreen(),
      ),

      GoRoute(
        path: AppRouter.storeTrialType,
        name: AppRouter.storeTrialType,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return BlocProvider(
            create: (context) => MerchantRegisterCubit(sl<MerchantAuthRepo>()),
            child: StoreTrialTypesScreen(data: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.merchantImagesAndSocialMedia,
        name: AppRouter.merchantImagesAndSocialMedia,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              SetupMerchantSocialMediaCubit(sl<MerchantAuthRepo>()),
          child: const MerchantImagesAndSocialMedia(),
        ),
      ),

      GoRoute(
        path: AppRouter.pendingMerchantRegisterScreen,
        name: AppRouter.pendingMerchantRegisterScreen,
        builder: (context, state) => const PendingMerchantRegisterScreen(),
      ),

      GoRoute(
        path: AppRouter.selectingFromBottomNavBar,
        name: AppRouter.selectingFromBottomNavBar,
        builder: (context, state) => const SelectingFromBottomNavBar(),
      ),

      GoRoute(
        path: AppRouter.productDetailsScreen,
        name: AppRouter.productDetailsScreen,
        builder: (context, state) {
          final extra = state.extra as String;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => ProductByIdCubit(sl<HomeRepository>()),
              ),
              BlocProvider(
                create: (context) =>
                    AddOrRemoveFromWishlistCubit(sl<HomeRepository>()),
              ),
              BlocProvider(
                create: (context) => AddToCartCubit(sl<CartRepository>()),
              ),
            ],
            child: ProductDetailsScreen(productId: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.productsByCategoryScreen,
        name: AppRouter.productsByCategoryScreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    SubCategoriesCubit(sl<CategoriesRepository>()),
              ),

              BlocProvider(
                create: (context) =>
                    ProductsByCategoryCubit(sl<CategoriesRepository>()),
              ),
              BlocProvider(
                create: (context) => ToggleBetweenSubCategoriesCubit(),
              ),
              BlocProvider(
                create: (context) =>
                    AddOrRemoveFromWishlistCubit(sl<HomeRepository>()),
              ),
              BlocProvider(
                create: (context) => AddToCartCubit(sl<CartRepository>()),
              ),
            ],
            child: ProductsByCategoryScreen(
              categoryId: extra['categoryId'],
              appBarTitle: extra['appBarTitle'],
            ),
          );
        },
      ),

      GoRoute(
        path: AppRouter.platformDetailsScreen,
        name: AppRouter.platformDetailsScreen,
        builder: (context, state) => const PlatformDetailsScreen(),
      ),

      GoRoute(
        path: AppRouter.chatScreen,
        name: AppRouter.chatScreen,
        builder: (context, state) => const ChatScreen(),
      ),
      GoRoute(
        path: AppRouter.cartScreen,
        name: AppRouter.cartScreen,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => RemoveFromCartCubit(sl<CartRepository>()),
            ),
            BlocProvider(
              create: (context) =>
                  CartItemsTotalAndCountCubit(sl<CartRepository>()),
            ),

            BlocProvider(
              create: (context) =>
                  UpdateCartQuantityCubit(sl<CartRepository>()),
            ),
          ],
          child: const CartScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.orderDetailsScreen,
        name: AppRouter.orderDetailsScreen,
        builder: (context, state) {
          final extra = state.extra as OrdersResponseModel;
          return OrderDetailsScreen(order: extra);
        },
      ),

      GoRoute(
        path: AppRouter.checkoutScreen,
        name: AppRouter.checkoutScreen,
        builder: (context, state) {
          final extra = state.extra as List<CartResponseModel>;
          return BlocProvider(
            create: (context) => CreateOrderCubit(sl<CartRepository>()),
            child: CheckOutScreen(items: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.favouritesScreen,
        name: AppRouter.favouritesScreen,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              RemoveFromWishListCubit(sl<WishListRepository>()),
          child: const FavouriteScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.personalInfoScreen,
        name: AppRouter.personalInfoScreen,
        builder: (context, state) => const PersonalInfoScreen(),
      ),

      GoRoute(
        path: AppRouter.editPersonalInfoScreen,
        name: AppRouter.editPersonalInfoScreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    UpdateProfileCubit(sl<ProfileRepository>()),
              ),
              BlocProvider(
                create: (context) =>
                    UploadProfilePhotoCubit(sl<ProfileRepository>()),
              ),
            ],
            child: EditPersonalInformationScreen(
              fullName: extra['fullName'],
              photo: extra['photo'],
              email: extra['email'],
              phone: extra['phone'],
            ),
          );
        },
      ),

      GoRoute(
        path: AppRouter.auctionScreen,
        name: AppRouter.auctionScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => GetAuctionsCubit(sl<AuctionsRepository>()),
          child: const AuctionScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.auctionDetailsScreen,
        name: AppRouter.auctionDetailsScreen,
        builder: (context, state) {
          final extra = state.extra as GetAuctionModel;
          return NewerAuctionDetails(auction: extra);
        },
      ),

      GoRoute(
        path: AppRouter.notificationScreen,
        name: AppRouter.notificationScreen,
        builder: (context, state) => const NotificationScreen(),
      ),

      GoRoute(
        path: AppRouter.homeMerchantScreen,
        name: AppRouter.homeMerchantScreen,
        builder: (context, state) => const HomeMerchantScreen(),
      ),

      GoRoute(
        path: AppRouter.merchantSelectingFromBottomNavBar,
        name: AppRouter.merchantSelectingFromBottomNavBar,
        builder: (context, state) => const MerchantSelectingFromBottomNavBar(),
      ),

      GoRoute(
        path: AppRouter.merchantProductDetailsScreen,
        name: AppRouter.merchantProductDetailsScreen,
        builder: (context, state) {
          final extra = state.extra as String;
          return MultiBlocProvider(
            providers: [
            
              BlocProvider(
                create: (context) =>
                    DeleteMerchantProductCubit(sl<ProductMerchantRepository>()),
              ),

              BlocProvider(
                create: (context) =>
                    UpdateMerchantProductCubit(sl<ProductMerchantRepository>()),
              ),
            ],
            child: MerchantProductDetailsScreen(productId: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.addMerchantProductScreen,
        name: AppRouter.addMerchantProductScreen,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              CreateMerchantProductCubit(sl<ProductMerchantRepository>()),
          child: const AddMerchantProductScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.editMerchantProductScreen,
        name: AppRouter.editMerchantProductScreen,
        builder: (context, state) {
          final extra = state.extra as MerchantSingleProductModel;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    UpdateMerchantProductCubit(sl<ProductMerchantRepository>()),
              ),
                BlocProvider(
                create: (context) =>
                    DeleteMerchantProductCubit(sl<ProductMerchantRepository>()),
              ),
            ],
            child: EditMerchantProductScreen(product: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.orderDetailsMerchantScreen,
        name: AppRouter.orderDetailsMerchantScreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return OrderDetailsMerchantScreen(
            numberOfOrder: extra['numberOfOrder'] as String,
            orderDate: extra['orderDate'] as DateTime,
            totalPrice: extra['totalPrice'] as String,
            deliveryCost: extra['deliveryCost'] as String,
            paymentMethod: extra['paymentMethod'] as String,
            shippingAddress: extra['shippingAddress'] as String,
            currency: extra['currency'] as String,
          );
        },
      ),

      GoRoute(
        path: AppRouter.merchantNotificationScreen,
        name: AppRouter.merchantNotificationScreen,
        builder: (context, state) => const MerchantNotificationScreen(),
      ),

      GoRoute(
        path: AppRouter.chooseDeliveryCompanyScreen,
        name: AppRouter.chooseDeliveryCompanyScreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return BlocProvider(
            create: (context) =>
                GetShippingCompainesCubit(sl<MerchantAuthRepo>()),
            child: ChooseDeliveryCompanyScreen(data: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.promoterOnBoarding,
        name: AppRouter.promoterOnBoarding,
        builder: (context, state) => const PromoterOnBoarding(),
      ),

      GoRoute(
        path: AppRouter.promoterRegister,
        name: AppRouter.promoterRegister,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              PromoterRegisterCubit(sl<AuthPromoterRepository>()),
          child: const PromoterRegisterScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.promoterPendingRegister,
        name: AppRouter.promoterPendingRegister,
        builder: (context, state) => const PendingPromoterRegisterScreen(),
      ),

      GoRoute(
        path: AppRouter.promoterSelectingFromBottomNavBar,
        name: AppRouter.promoterSelectingFromBottomNavBar,
        builder: (context, state) => const PromoterSelectingFromBottomNavBar(),
      ),

      GoRoute(
        path: AppRouter.promoterProductDetailsScreen,
        name: AppRouter.promoterProductDetailsScreen,
        builder: (context, state) {
          final extra = state.extra as String;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => ProductByIdCubit(sl<HomeRepository>()),
              ),
              BlocProvider(
                create: (context) =>
                    AddOrRemoveFromWishlistCubit(sl<HomeRepository>()),
              ),
              BlocProvider(
                create: (context) => AddToCartCubit(sl<CartRepository>()),
              ),
            ],
            child: PromoterProductDetails(productId: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.productForPromotingScreen,
        name: AppRouter.productForPromotingScreen,
        builder: (context, state) {
          final extra = state.extra as ProductResponseModel;
          return BlocProvider(
            create: (context) =>
                PromoterTarwwjProductCubit(sl<TarweejPromoterRepository>()),
            child: ProductForPromotingScreen(product: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.promoterEarningScreen,
        name: AppRouter.promoterEarningScreen,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              PromoterTarwwjProductCubit(sl<TarweejPromoterRepository>()),
          child: const EarningScreenPromoter(),
        ),
      ),

      GoRoute(
        path: AppRouter.promotedProductsScreen,
        name: AppRouter.promotedProductsScreen,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              GetPromotedProductsCubit(sl<TarweejPromoterRepository>()),
          child: const PromotedProducts(),
        ),
      ),

      GoRoute(
        path: AppRouter.promotedPlatformsScreen,
        name: AppRouter.promotedPlatformsScreen,
        builder: (context, state) => const PromotedPlatforms(),
      ),

      GoRoute(
        path: AppRouter.createCodeForPromoting,
        name: AppRouter.createCodeForPromoting,
        builder: (context, state) => const CreateCodeForPromotingScreen(),
      ),

      GoRoute(
        path: AppRouter.promoterPlatformDetailsScreen,
        name: AppRouter.promoterPlatformDetailsScreen,
        builder: (context, state) => const PromoterPlatformDetailsScreen(),
      ),

      GoRoute(
        path: AppRouter.platformForPromotingScreen,
        name: AppRouter.platformForPromotingScreen,
        builder: (context, state) => const PlatformForPromotingSharing(),
      ),

      GoRoute(
        path: AppRouter.deliveryOnBoarding,
        name: AppRouter.deliveryOnBoarding,
        builder: (context, state) => const DeliveryOnBoarding(),
      ),

      GoRoute(
        path: AppRouter.deliveryRegisterFirstPage,
        name: AppRouter.deliveryRegisterFirstPage,
        builder: (context, state) => const DeliveryRegisterFirstPage(),
      ),

      GoRoute(
        path: AppRouter.deliveryRegisterSecondPage,
        name: AppRouter.deliveryRegisterSecondPage,
        builder: (context, state) => const DeliveryRegisterSecondPage(),
      ),

      GoRoute(
        path: AppRouter.deliveryPendingRegister,
        name: AppRouter.deliveryPendingRegister,
        builder: (context, state) => const PendingDeliveryRegisterScreen(),
      ),

      GoRoute(
        path: AppRouter.homeDeliveryScreen,
        name: AppRouter.homeDeliveryScreen,
        builder: (context, state) => const HomeDeliveryScreen(),
      ),

      GoRoute(
        path: AppRouter.allOrdersDeliveryScreen,
        name: AppRouter.allOrdersDeliveryScreen,
        builder: (context, state) => const AllOrdersDeliveryScreen(),
      ),

      GoRoute(
        path: AppRouter.allOrderTrackingDeliveryScreen,
        name: AppRouter.allOrderTrackingDeliveryScreen,
        builder: (context, state) => const AllOrderTrackingScreen(),
      ),

      GoRoute(
        path: AppRouter.realEstateScreen,
        name: AppRouter.realEstateScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => RealEstatesCubit(sl<CategoriesRepository>()),
          child: const RealEstateCategoryScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.realEstateDetailsScreen,
        name: AppRouter.realEstateDetailsScreen,
        builder: (context, state) {
          final extra = state.extra as String;
          return BlocProvider(
            create: (context) =>
                RealEstatesDetailsCubit(sl<CategoriesRepository>()),
            child: RealStateDetailsScreen(estateId: extra),
          );
        },
      ),

      GoRoute(
        path: AppRouter.searchRealEstatesScreen,
        name: AppRouter.searchRealEstatesScreen,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => SearchEstatesCubit(sl<SearchRepository>()),
            child: const SearchEstatesScreen(),
          );
        },
      ),

      GoRoute(
        path: AppRouter.realEstateFilterScreen,
        name: AppRouter.realEstateFilterScreen,
        builder: (context, state) => const RealStateFilterScreen(),
      ),

      GoRoute(
        path: AppRouter.addAdvertisementFirstPage,
        name: AppRouter.addAdvertisementFirstPage,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return AddAdvertisementFirstScreen(
            categoryId: extra['categoryId'],
            type: extra['type'],
          );
        },
      ),

      GoRoute(
        path: AppRouter.addAdvertisementSecondPage,
        name: AppRouter.addAdvertisementSecondPage,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return AddAdvertisementSecondScreen(
            categoryId: extra['categoryId'],
            type: extra['type'],
            countries: extra['countries'],
            cities: extra['cities'],
          );
        },
      ),

      GoRoute(
        path: AppRouter.addAdvertisementThirdPage,
        name: AppRouter.addAdvertisementThirdPage,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return BlocProvider(
            create: (context) => AddAdCubit(sl<AdvertisementsRepository>()),
            child: AddAdvertisementThirdScreen(
              categoryId: extra['categoryId'],
              type: extra['type'],
              countries: extra['countries'],
              cities: extra['cities'],
              address: extra['address'],
              price: extra['price'],
              description: extra['description'],
            ),
          );
        },
      ),

      GoRoute(
        path: AppRouter.addvertisementPaymentTypeScreen,
        name: AppRouter.addvertisementPaymentTypeScreen,
        builder: (context, state) => const AdvertisementPaymentTypes(),
      ),

      GoRoute(
        path: AppRouter.sendAddSuccess,
        name: AppRouter.sendAddSuccess,
        builder: (context, state) => const AdsSuccessScreen(),
      ),

      GoRoute(
        path: AppRouter.searchProductsScreen,
        name: AppRouter.searchProductsScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => SearchProductsCubit(sl<SearchRepository>()),
          child: const SearchProductsScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.documentRulesScreen,
        name: AppRouter.documentRulesScreen,
        builder: (context, state) => const DocumentRulesScreen(),
      ),

      GoRoute(
        path: AppRouter.commonQuestionsScreen,
        name: AppRouter.commonQuestionsScreen,
        builder: (context, state) => const CommonQuestionsScreen(),
      ),

      GoRoute(
        path: AppRouter.ordersScreen,
        name: AppRouter.ordersScreen,
        builder: (context, state) => const OrdersScreen(),
      ),

      GoRoute(
        path: AppRouter.currenciesScreen,
        name: AppRouter.currenciesScreen,
        builder: (context, state) => const CurrenciesScreen(),
      ),

      GoRoute(
        path: AppRouter.shippingAddressScreen,
        name: AppRouter.shippingAddressScreen,
        builder: (context, state) => const ShippingAddressScreen(),
      ),

      GoRoute(
        path: AppRouter.successfullyCheckoutScreen,
        name: AppRouter.successfullyCheckoutScreen,
        builder: (context, state) => const SuccessfullyCheckoutScreen(),
      ),

      GoRoute(
        path: AppRouter.showAllProducts,
        name: AppRouter.showAllProducts,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => HomeCategoriesCubit(sl<HomeRepository>()),
            ),
            BlocProvider(
              create: (context) => HomeBrandsCubit(sl<HomeRepository>()),
            ),

            BlocProvider(
              create: (context) => ProductsHomeCubit(sl<HomeRepository>()),
            ),

            BlocProvider(
              create: (context) =>
                  AddOrRemoveFromWishlistCubit(sl<HomeRepository>()),
            ),

            BlocProvider(
              create: (context) => AddToCartCubit(sl<CartRepository>()),
            ),
          ],
          child: const ShowAllProductsScreen(),
        ),
      ),

      GoRoute(
        path: AppRouter.showBrands,
        name: AppRouter.showBrands,
        builder: (context, state) => BlocProvider(
          create: (context) => HomeBrandsCubit(sl<HomeRepository>()),
          child: const ShowAllBrands(),
        ),
      ),

      GoRoute(
        path: AppRouter.showSingleBrand,
        name: AppRouter.showSingleBrand,
        builder: (context, state) => const ShowSingleBrand(),
      ),
    ],
  );
}

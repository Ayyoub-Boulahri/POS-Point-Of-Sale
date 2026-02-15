import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:pos/model/article_en_kit.dart';
import 'package:pos/screens/articles/add_article_codebar.dart';
import 'package:pos/screens/articles/article_details_screen.dart';
import 'package:pos/screens/articles/articles_screen.dart';
import 'package:pos/screens/articles/new_article_infos_screen.dart';
import 'package:pos/screens/articleskits_screen.dart';
import 'package:pos/screens/barcde_scanner_screen.dart';
import 'package:pos/screens/client/add_client_screen.dart';
import 'package:pos/screens/client/client_screen.dart';
import 'package:pos/screens/detailscreen.dart';
import 'package:pos/screens/encaissements/encaissement_detail_screen.dart';
import 'package:pos/screens/encaissements/encaissement_screen.dart';
import 'package:pos/screens/entreeStock/add_item_stock_screen.dart';
import 'package:pos/screens/entreeStock/confirm_stock_screen.dart';
import 'package:pos/screens/entreeStock/entree_stock_extra_infos_screen.dart';
import 'package:pos/screens/entreeStock/entree_stock_screen.dart';
import 'package:pos/screens/entreeStock/receipt_screen.dart';
import 'package:pos/screens/profile_screen.dart';
import 'package:pos/screens/splash_screen.dart';
import 'package:pos/screens/ventes/cart_screen.dart';
import 'package:pos/screens/ventes/choose_client_screen.dart';
import 'package:pos/screens/ventes/facture_screen.dart';
import 'package:pos/screens/ventes/vente_payement_screen.dart';
import 'package:pos/widget/app_drawer.dart';
import '../middlewares/auth_middleware.dart';
import '../model/client.dart';
import '../screens/client/client_detail_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import 'routes_names.dart';

class Routes {
  static final List<GetPage> routes = [
    // spalsh screen

    GetPage(
      name: RoutesNames.splash,
      page: () => const SplashScreen(),
    ),

    // login

    GetPage(
      name: RoutesNames.login,
      page: () => const LoginScreen(),
    ),

    // app drawer

    GetPage(
      name: RoutesNames.appDrawer,
      page: () => const AppDrawer(),
      middlewares: [AuthMiddleware()],
    ),

    // home

    GetPage(
      name: RoutesNames.home,
      page: () => HomeScreen(),
      middlewares: [AuthMiddleware()],
    ),

    // profile

    GetPage(
      name: RoutesNames.profile,
      page: () => ProfileScreen(),
      middlewares: [AuthMiddleware()],
    ),

    // Gestion des clients

    GetPage(
      name: RoutesNames.client,
      page: () => ClientScreen(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: RoutesNames.clientDetail,
      page: () => ClientDetailScreen(client: Get.arguments as Client),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: RoutesNames.addClient,
      page: () => AddClientScreen(),
      middlewares: [AuthMiddleware()],
    ),

    // Gestion des articles

    GetPage(
      name: RoutesNames.articles,
      page: () => ArticlesScreen(),
    ),
    GetPage(
      name: RoutesNames.articleDetail,
      page: () => ArticleDetailsScreen(article: Get.arguments['article']),
    ),
    GetPage(
      name: RoutesNames.addArticleCodeBar,
      page: () => const AddArticleCodebar(),
    ),
    GetPage(
      name: RoutesNames.newArticleInfos,
      page: () => const NewArticleInfosScreen(),
    ),

    // Gestion des articles en kit
    GetPage(
      name: RoutesNames.articlesEnKit,
      page: () => ArticlesKitsScreen(),
    ),
    GetPage(
      name: RoutesNames.articlesEnKitDetails,
      page: () => ArticleEnKitDetailsScreen(
        articleEnKit: Get.arguments as ArticleEnKit,
      ),
    ),

    // Gestion d'entree stock

    GetPage(
      name: RoutesNames.entreeStock,
      page: () => EntreeStockScreen(),
    ),
    GetPage(
      name: RoutesNames.addItemStock,
      page: () => AddItemStock(
        controller: Get.arguments["controller"],
        typePage: Get.arguments["typePage"],
      ),
    ),
    GetPage(
      name: RoutesNames.confirmStock,
      page: () => const ConfirmStockScreen(),
    ),
    GetPage(
      name: RoutesNames.entreeStockExtraInfos,
      page: () => const EntreeStockExtraInfosScreen(),
    ),
    GetPage(
      name: RoutesNames.receiptStock,
      page: () => const ReceiptScreen(),
    ),

    // Gestion des ventes

    GetPage(
      name: RoutesNames.chooseClient,
      page: () => ChooseClientScreen(),
    ),
    //Vente
    GetPage(
      name: RoutesNames.cart,
      page: () => const CartScreen(),
    ),
    GetPage(
      name: RoutesNames.ventePayment,
      page: () => const VentePayementScreen(),
    ),
    GetPage(
      name: RoutesNames.factureVente,
      page: () => const FactureScreen(),
    ),

    // scan screen

    GetPage(
      name: RoutesNames.scan,
      page: () =>
          BarcodeScannerScreen(onCodeScanned: Get.arguments["onCodeScanned"]),
    ),
    //Encaissement
    GetPage(
      name: RoutesNames.encaissement,
      page: () => EncaissementScreen(),
    ),
    GetPage(
      name: RoutesNames.encaissementDetail,
      page: () => EncaissementDetailScreen(encaissement: Get.arguments),
    ),
  ];
}

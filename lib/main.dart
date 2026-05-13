import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:atd/core/database/database_helper.dart';
import 'package:atd/features/home_navigation_feature/display/pages/home_screen.dart';
import 'package:atd/features/image_upload_feature/display/providers/image_upload_provider.dart';
import 'package:atd/features/login_feature/display/pages/login_screen.dart';
import 'package:atd/features/login_feature/display/pages/splash_screen.dart';
import 'package:atd/features/routine_feature/display/pages/dashboard_screen.dart';
import 'package:atd/features/vehicle_readings_feature/display/providers/vehicle_details_provider.dart';
import 'package:atd/providers/stock_in_list_provider.dart';
import 'package:atd/providers/stock_out_list_provider.dart';
import 'package:atd/providers/stock_transfer_navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:atd/utils/utils_export.dart';

import 'features/routine_feature/display/pages/delivery/delivery_screen.dart';
import 'i18n/language_memory.dart';
import 'i18n/language_provider.dart';
import 'utils/widgets/provider_export.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper().init();
  await LanguageMemory.instance.init();

  //final BackgroundService backgroundService = BackgroundServiceImpl();
  //await backgroundService.init();
  // await BackgroundService().initializeService();
  // handleDeepLink();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider(initialLang: LanguageMemory.current)),

        ChangeNotifierProvider(create: (context) => DrawerNavigationProvider()),
        ChangeNotifierProvider(create: (context) => VehicleChecksProvider()),
        ChangeNotifierProvider(create: (context) => DispenserChecksProvider()),
        ChangeNotifierProvider(create: (context) => RoutinesProvider()),
        ChangeNotifierProvider(
            create: (context) => DispenserPageNavigationProvider()),
        ChangeNotifierProvider(create: (context) => DispenserReportsProvider()),
        ChangeNotifierProvider(
            create: (context) => StockTransferNavigationProvider()),
        ChangeNotifierProvider(create: (context) => StockInListProvider()),
        ChangeNotifierProvider(create: (context) => StockOutListProvider()),
        ChangeNotifierProvider(create: (context) => LoginProvider()),
        ChangeNotifierProvider(create: (context) => ImageUploadProvider()),
        ChangeNotifierProvider(create: (context) => VehicleReadingsProvider()),
      ],
      child: MyApp(),
    ),
  );
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    initDeepLinks();
    super.initState();
  }

  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  Future<void> initDeepLinks() async {
    _appLinks = AppLinks();

    // Check initial link if app was in cold state (terminated)
    final appLink = await _appLinks.getInitialAppLink();
    if (appLink != null) {
      print('getInitialAppLink: $appLink');
      openAppLink(appLink);
    }

    // Handle link when app is in warm state (front or background)
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      print('onAppLink: $uri');
      openAppLink(uri);
    });
  }

  void openAppLink(Uri uri) {
    Map<String, String> queryParams = uri.queryParameters;
    String orderQty = queryParams['order_quantity'] ?? '';
    String startTOT = queryParams['start_totalizer'] ?? '';
    String endTOT = queryParams['end_totalizer'] ?? '';
    //String orderQty = queryParams['order_quantity'] ?? '';
    String parameter2 = queryParams['due_date'] ?? '';

    print(orderQty);
    print('Start Totalizer : $startTOT');
    print('End Totalizer : $endTOT');

    // navigatorKey.currentState
    //     ?.pushNamed("/delivery_screen", arguments: double.tryParse(orderQty) ?? 0.0);

    navigatorKey.currentState?.pushNamed(
      "/delivery_screen",
      arguments: {
        "orderQty": double.tryParse(orderQty) ?? 0.0,
        "startTOT": double.tryParse(startTOT) ?? 0.0,
        "endTOT": double.tryParse(endTOT) ?? 0.0,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: navigatorKey,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const HomeScreen(),
        // '/delivery_screen': (context) => const DeliveryScreen(index: 1,),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/delivery_screen') {
          // Retrieve the value.
          // var dispensedQty = settings.arguments as double;

          final arguments = settings.arguments as Map<String, dynamic>;

    // Extract the values from the map.
    final double dispensedQty = arguments["orderQty"] ?? 0.0;
    final double startTOT = arguments["startTOT"] ?? 0.0;
    final double endTOT = arguments["endTOT"] ?? 0.0;

          return MaterialPageRoute(
              builder: (_) => DeliveryScreen(
                    index: indexValue.value,
                    dispensedQty: dispensedQty ?? 0.0,
                    startTotalizer: startTOT??0.0,
                    endTotalizer: endTOT??0.0,
                    cameFrom: "MDUAPP",
                  )); // Pass it to BarPage.
        }
        return null; // Let `onUnknownRoute` handle this behavior.
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: secondary500,        // AppBar bg
          foregroundColor: Colors.white,      // <-- title & back button color
          titleTextStyle: TextStyle(          // optional: custom title style
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: IconThemeData(color: Colors.white),        // leading icons
          actionsIconTheme: IconThemeData(color: Colors.white), // action icons
          systemOverlayStyle: SystemUiOverlayStyle(             // status bar icons
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light, // Android
            statusBarBrightness: Brightness.dark,      // iOS
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: secondary500,
          foregroundColor: Colors.white, // <-- FAB icon color
        ),
        primarySwatch: Colors.blueGrey,
        fontFamily: GoogleFonts.poppins().fontFamily,
        progressIndicatorTheme: const ProgressIndicatorThemeData(color: primary500),
        iconTheme: const IconThemeData(color: Colors.white), // optional global default
        textTheme: const TextTheme(titleSmall: TextStyle(color: Colors.white)),
      ),
  /*    theme: ThemeData(
          appBarTheme: const AppBarTheme(color: secondary500),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
              backgroundColor: secondary500),
          primarySwatch: Colors.blueGrey,
          fontFamily: GoogleFonts.poppins().fontFamily,
          progressIndicatorTheme:
              const ProgressIndicatorThemeData(color: primary500),
          textTheme:
              const TextTheme(bodyMedium:TextStyle(color: Colors.black38))),*/
    );
  }
}

// void handleDeepLink() async {
//   Uri? initialUri;
//   // Platform messages may fail, so we use a try/catch PlatformException.
//   try {
//     initialUri = await getInitialUri();
//     print("$initialUri");
//     if (initialUri != null) handleLink(initialUri);
//   } catch (e) {
//     // Handle exceptions here, if necessary.
//   }
//
//   // if (initialUri != null) {
//   //   // Handle the initial deep link.
//   //   handleLink(initialUri);
//   // }
//
//  // Attach a listener to handle incoming deep links.
//   _linkSubscription = _appLinks.uriLinkStream.listen((Uri? uri) {
//     if (uri != null) {
//       // Handle the deep link.
//       handleLink(uri);
//     }
//   });
// }

/*
void handleLink(Uri uri) {
  Map<String, String> queryParams = uri.queryParameters;
  String parameter1 = queryParams['order_quantity'] ?? '';
  String parameter2 = queryParams['due_date'] ?? '';

  String destinationScreen;

  // Parse the uri and navigate accordingly.
  // Example: Check uri.path to determine the destination screen.
  Future.delayed(Duration(seconds: 3),(){
    navigatorKey.currentState?.pushNamed('/delivery_screen');
  });

  print('Parameter 1: $parameter1');
  print('Parameter 1: $parameter2');
  print('Received deep link: $uri');
}
*/

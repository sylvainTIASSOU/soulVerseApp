dart run flutter_flavorizr
dart run flutter_flavorizr -p android:icons ios:icons


dart run build_runner build
dart run build_runner watch

https://github.com/scrollmapper/bible_databases

Platform  Firebase App Id
android   1:968929524630:android:b766f1bcba7cedd7d17bb7
ios       1:968929524630:ios:997af1f82257433bd17bb7

 title: F.title,
      initialBinding: AppPages.routes.first.binding,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: _flavorBanner(child: HomeView(), show: kDebugMode),

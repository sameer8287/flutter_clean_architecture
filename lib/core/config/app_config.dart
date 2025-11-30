abstract class AppEnvironment {
  String get appName;

  String get baseUrl;
}

class Development implements AppEnvironment {
  @override
  String get baseUrl => 'https://api.dev.example.com';

  @override
  // TODO: implement appName
  String get appName => "DEV APP";
}

class Production implements AppEnvironment {
  @override
  String get baseUrl => 'https://api.example.com';

  @override
  // TODO: implement appName
  String get appName => "PROD APP";
}

class AppConfig {
  AppConfig._();

  static final AppConfig _instance = AppConfig._();

  factory AppConfig() {
    return _instance;
  }

  late AppEnvironment environment;

  void init(ENV env) {
    switch (env) {
      case ENV.DEV:
        environment = Development();
        break;
      case ENV.PROD:
        environment = Production();
        break;
    }
  }
}

enum ENV { DEV, PROD }

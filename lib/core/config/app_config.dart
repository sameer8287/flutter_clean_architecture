abstract class AppEnvironment {
  String get appName;

  String get baseUrl;
}

class Development implements AppEnvironment {
  @override
  String get baseUrl => 'https://api.themoviedb.org/3';

  @override
  String get appName => "DEV APP";
}

class Production implements AppEnvironment {
  @override
  String get baseUrl => 'https://api.themoviedb.org/3';

  @override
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

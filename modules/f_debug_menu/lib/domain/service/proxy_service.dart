abstract class ProxyService {
  void setProxy({required String proxy});

  void clearProxy();

  String? getCurrentProxy();
}

class ServerException implements Exception {}
class CacheException implements Exception {}
class NFCException implements Exception {
  final String message;
  NFCException(this.message);
}

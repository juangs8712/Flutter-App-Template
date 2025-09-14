
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
enum RequestMethod {
  get,
  post,
  put,
  patch,
  delete,
  upload;

  // -----------------------------------------------------
  factory RequestMethod.fromString(String method) {
    switch (method.toUpperCase()) {
      case 'GET':
        return RequestMethod.get;
      case 'POST':
        return RequestMethod.post;
      case 'PUT':
        return RequestMethod.put;
      case 'PATCH':
        return RequestMethod.patch;
      case 'DELETE':
        return RequestMethod.delete;
      case 'UPLOAD':
        return RequestMethod.upload;
      default:
        throw ArgumentError('Invalid Request method: $method');
    }
  }
  // -----------------------------------------------------
  bool get isGet    => this == RequestMethod.get;
  bool get isPost   => this == RequestMethod.post;
  bool get isPut    => this == RequestMethod.put;
  bool get isPatch  => this == RequestMethod.patch;
  bool get isDelete => this == RequestMethod.delete;
  bool get isUpload => this == RequestMethod.upload;
  // -----------------------------------------------------
  /// Converts the enum value to a string representation.
  /// This is useful for logging or displaying the method name.
  ///
  /// @return A string representing the HTTP method.
  /// 
  /// For example, [RequestMethod.get] returns `GET`.
  String get name {
    switch (this) {
      case RequestMethod.get:
        return 'GET';
      case RequestMethod.post:
        return 'POST';
      case RequestMethod.put:
        return 'PUT';
      case RequestMethod.patch:
        return 'PATCH';
      case RequestMethod.delete:
        return 'DELETE';
      case RequestMethod.upload:
        return 'UPLOAD';
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
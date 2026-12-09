class MockResponse {
  const MockResponse(this.statusCode, this.body);

  const MockResponse.ok(this.body) : statusCode = 200;

  const MockResponse.notFound()
    : statusCode = 404,
      body = const {'message': 'Not found'};

  const MockResponse.serverError()
    : statusCode = 500,
      body = const {'message': 'Something went wrong'};

  final int statusCode;
  final Map<String, Object?> body;
}

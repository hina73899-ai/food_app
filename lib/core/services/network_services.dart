import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:food_app/core/services/base_services.dart';
import 'package:food_app/core/services/exceptions/app_exception.dart';
import 'package:http/http.dart' as http;

class NetworkServices implements BaseServices {
  NetworkServices({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  // ---------------------------------------------------------------------------
  // REQUEST HANDLER
  // ---------------------------------------------------------------------------

  Future<dynamic> _request(Future<http.Response> Function() request) async {
    try {
      final response = await request().timeout(
        const Duration(seconds: 15),
        onTimeout: () => throw const RequestTimeoutException(
          'The server is taking too long to respond. Please try again.',
        ),
      );
      return _handleResponse(response);
    } on RequestTimeoutException catch (e, stackTrace) {
      debugPrint('Request timeout: ${e.message}');
      Error.throwWithStackTrace(e, stackTrace);
    } on SocketException catch (e, stackTrace) {
      const exception = ConnectionException(
        'No internet connection. Please check your network.',
      );

      debugPrint('SocketException: $e');

      Error.throwWithStackTrace(exception, stackTrace);
    } on HandshakeException catch (e, stackTrace) {
      const exception = CertificateException();

      debugPrint('HandshakeException: $e');

      Error.throwWithStackTrace(exception, stackTrace);
    } on FormatException catch (e, stackTrace) {
      const exception = ParseException(
        'Invalid response received from server.',
      );

      debugPrint('FormatException: $e');

      Error.throwWithStackTrace(exception, stackTrace);
    } on IOException catch (e, stackTrace) {
      const exception = NetworkException('A network or I/O error occurred.');

      debugPrint('IOException: $e');

      Error.throwWithStackTrace(exception, stackTrace);
    } catch (e, stackTrace) {
      debugPrint('Unknown error: $e');

      Error.throwWithStackTrace(const UnknownException(), stackTrace);
    }
  }

  // ---------------------------------------------------------------------------
  // RESPONSE HANDLER & STATUS CODE CHECK
  // ---------------------------------------------------------------------------

  dynamic _handleResponse(http.Response response) {
    dynamic responseData;

    try {
      if (response.body.isNotEmpty) {
        responseData = jsonDecode(response.body);
      }
    } catch (_) {
      responseData = response.body;
    }

    if (response.statusCode >= 200 && response.statusCode <= 299) {
      return responseData;
    }

    final exception = _mapStatusCode(response.statusCode, responseData);

    debugPrint(
      '${response.request?.method} '
      '${response.request?.url}\n'
      'Error: ${exception.message}\n'
      'Status: ${exception.statusCode}',
    );

    throw exception;
  }

  // ---------------------------------------------------------------------------
  // HTTP STATUS CODE MAPPER
  // ---------------------------------------------------------------------------

  AppException _mapStatusCode(int? statusCode, dynamic data) {
    final message = _extractMessage(data);

    switch (statusCode) {
      // -----------------------------------------------------------------------
      // 1xx - INFORMATIONAL
      // -----------------------------------------------------------------------

      case 100:
        return const ResponseException('Continue.', statusCode: 100);

      case 101:
        return const ResponseException('Switching protocols.', statusCode: 101);

      case 102:
        return const ResponseException('Processing.', statusCode: 102);

      case 103:
        return const ResponseException('Early hints.', statusCode: 103);

      // -----------------------------------------------------------------------
      // 2xx - SUCCESS
      // -----------------------------------------------------------------------

      case 200:
        return const ResponseException(
          'Request completed successfully.',
          statusCode: 200,
        );

      case 201:
        return const ResponseException(
          'Resource created successfully.',
          statusCode: 201,
        );

      case 202:
        return const ResponseException(
          'Request accepted for processing.',
          statusCode: 202,
        );

      case 203:
        return const ResponseException(
          'Non-authoritative information.',
          statusCode: 203,
        );

      case 204:
        return const ResponseException(
          'Request completed with no content.',
          statusCode: 204,
        );

      case 205:
        return const ResponseException(
          'Content should be reset.',
          statusCode: 205,
        );

      case 206:
        return const ResponseException('Partial content.', statusCode: 206);

      case 207:
        return const ResponseException(
          'Multi-status response.',
          statusCode: 207,
        );

      case 208:
        return const ResponseException('Already reported.', statusCode: 208);

      case 226:
        return const ResponseException('IM used.', statusCode: 226);

      // -----------------------------------------------------------------------
      // 3xx - REDIRECTION
      // -----------------------------------------------------------------------

      case 300:
        return MultipleChoicesException(
          _message(message, 'Multiple resource choices are available.'),
        );

      case 301:
        return MovedPermanentlyException(
          _message(message, 'The requested resource has moved permanently.'),
        );

      case 302:
        return FoundException(
          _message(
            message,
            'The requested resource is temporarily located elsewhere.',
          ),
        );

      case 303:
        return SeeOtherException(
          _message(message, 'See another resource for the requested result.'),
        );

      case 304:
        return NotModifiedException(
          _message(message, 'The resource has not been modified.'),
        );

      case 305:
        return UseProxyException(
          _message(
            message,
            'The requested resource must be accessed through a proxy.',
          ),
        );

      case 307:
        return TemporaryRedirectException(
          _message(message, 'The resource has been temporarily redirected.'),
        );

      case 308:
        return PermanentRedirectException(
          _message(message, 'The resource has been permanently redirected.'),
        );

      // -----------------------------------------------------------------------
      // 4xx - CLIENT ERRORS
      // -----------------------------------------------------------------------

      case 400:
        return BadRequestException(_message(message, 'Bad request.'));

      case 401:
        return AuthenticationException(
          _message(message, 'Authentication required.'),
        );

      case 402:
        return PaymentRequiredException(
          _message(message, 'Payment is required.'),
        );

      case 403:
        return AuthorizationException(
          _message(
            message,
            'You do not have permission to perform this action.',
          ),
        );

      case 404:
        return NotFoundException(
          _message(message, 'The requested resource was not found.'),
        );

      case 405:
        return MethodNotAllowedException(
          _message(message, 'This HTTP method is not allowed.'),
        );

      case 406:
        return NotAcceptableException(
          _message(message, 'The requested response format is not acceptable.'),
        );

      case 407:
        return ProxyAuthenticationException(
          _message(message, 'Proxy authentication is required.'),
        );

      case 408:
        return HttpRequestTimeoutException(
          _message(message, 'The server timed out waiting for the request.'),
        );

      case 409:
        return ConflictException(
          _message(
            message,
            'The request conflicts with the current server state.',
          ),
        );

      case 410:
        return GoneException(
          _message(message, 'The requested resource is no longer available.'),
        );

      case 411:
        return LengthRequiredException(
          _message(message, 'The Content-Length header is required.'),
        );

      case 412:
        return PreconditionFailedException(
          _message(message, 'The request precondition failed.'),
        );

      case 413:
        return ContentTooLargeException(
          _message(message, 'The request content is too large.'),
        );

      case 414:
        return UriTooLongException(
          _message(message, 'The requested URI is too long.'),
        );

      case 415:
        return UnsupportedMediaTypeException(
          _message(message, 'The requested media type is not supported.'),
        );

      case 416:
        return RangeNotSatisfiableException(
          _message(message, 'The requested range cannot be satisfied.'),
        );

      case 417:
        return ExpectationFailedException(
          _message(message, 'The request expectation could not be met.'),
        );

      case 418:
        return TeapotException(
          _message(message, 'The server refuses to brew coffee with a teapot.'),
        );

      case 421:
        return MisdirectedRequestException(
          _message(message, 'The request was directed to an incorrect server.'),
        );

      case 422:
        return UnprocessableContentException(
          _message(message, 'The submitted data could not be processed.'),
        );

      case 423:
        return LockedException(
          _message(message, 'The requested resource is locked.'),
        );

      case 424:
        return FailedDependencyException(
          _message(
            message,
            'The request failed because of a previous request.',
          ),
        );

      case 425:
        return TooEarlyException(
          _message(message, 'The server refused to process this request yet.'),
        );

      case 426:
        return UpgradeRequiredException(
          _message(message, 'A different HTTP protocol version is required.'),
        );

      case 428:
        return PreconditionRequiredException(
          _message(message, 'A request precondition is required.'),
        );

      case 429:
        return RateLimitException(
          _message(message, 'Too many requests. Please try again later.'),
        );

      case 431:
        return RequestHeaderFieldsTooLargeException(
          _message(message, 'Request headers are too large.'),
        );

      case 451:
        return LegalRestrictionException(
          _message(
            message,
            'The requested resource is unavailable for legal reasons.',
          ),
        );

      // -----------------------------------------------------------------------
      // 5xx - SERVER ERRORS
      // -----------------------------------------------------------------------

      case 500:
        return InternalServerException(
          _message(message, 'Internal server error.'),
        );

      case 501:
        return NotImplementedException(
          _message(
            message,
            'This functionality is not implemented by the server.',
          ),
        );

      case 502:
        return BadGatewayException(
          _message(
            message,
            'The server received an invalid response from an upstream server.',
          ),
        );

      case 503:
        return ServiceUnavailableException(
          _message(message, 'The service is temporarily unavailable.'),
        );

      case 504:
        return GatewayTimeoutException(
          _message(message, 'The upstream server took too long to respond.'),
        );

      case 505:
        return HttpVersionNotSupportedException(
          _message(message, 'The HTTP version is not supported by the server.'),
        );

      case 506:
        return VariantAlsoNegotiatesException(
          _message(
            message,
            'The server has an internal content negotiation error.',
          ),
        );

      case 507:
        return InsufficientStorageException(
          _message(
            message,
            'The server does not have enough storage to complete the request.',
          ),
        );

      case 508:
        return LoopDetectedException(
          _message(message, 'The server detected an infinite processing loop.'),
        );

      case 510:
        return NotExtendedException(
          _message(message, 'The requested HTTP extension is not supported.'),
        );

      case 511:
        return NetworkAuthenticationException(
          _message(message, 'Network authentication is required.'),
        );

      default:
        return _mapUnknownStatusCode(statusCode, message, data);
    }
  }

  // ---------------------------------------------------------------------------
  // UNKNOWN / UNLISTED STATUS CODES
  // ---------------------------------------------------------------------------

  AppException _mapUnknownStatusCode(
    int? statusCode,
    String? message,
    dynamic data,
  ) {
    final resolvedMessage = _message(
      message,
      'Unexpected response from the server.',
    );

    if (statusCode == null) {
      return ResponseException(resolvedMessage, data: data);
    }

    if (statusCode >= 300 && statusCode <= 399) {
      return RedirectException(
        resolvedMessage,
        statusCode: statusCode,
        data: data,
      );
    }

    if (statusCode >= 400 && statusCode <= 499) {
      return ClientException(
        resolvedMessage,
        statusCode: statusCode,
        data: data,
      );
    }

    if (statusCode >= 500 && statusCode <= 599) {
      return ServerException(
        resolvedMessage,
        statusCode: statusCode,
        data: data,
      );
    }

    return ResponseException(
      resolvedMessage,
      statusCode: statusCode,
      data: data,
    );
  }

  // ---------------------------------------------------------------------------
  // SERVER MESSAGE
  // ---------------------------------------------------------------------------

  String? _extractMessage(dynamic data) {
    if (data is Map) {
      final candidates = [
        data['message'],
        data['error'],
        data['detail'],
        data['description'],
        data['title'],
      ];

      for (final value in candidates) {
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
    }

    if (data is String && data.trim().isNotEmpty) {
      return data.trim();
    }

    return null;
  }

  // ---------------------------------------------------------------------------
  // NULL-SAFE MESSAGE RESOLVER
  // ---------------------------------------------------------------------------

  String _message(String? message, String fallback) {
    if (message != null && message.trim().isNotEmpty) {
      return message.trim();
    }

    return fallback;
  }

  // ---------------------------------------------------------------------------
  // HELPER: BODY ENCODER
  // ---------------------------------------------------------------------------

  dynamic _encodeBody(dynamic body) {
    if (body == null || body is String) {
      return body;
    }
    return jsonEncode(body);
  }

  // ---------------------------------------------------------------------------
  // GET
  // ---------------------------------------------------------------------------

  @override
  Future<dynamic> get(String url, {Map<String, String>? headers}) {
    return _request(() => _client.get(Uri.parse(url), headers: headers));
  }

  // ---------------------------------------------------------------------------
  // POST
  // ---------------------------------------------------------------------------

  @override
  Future<dynamic> post(
    String url, {
    Map<String, String>? headers,
    required dynamic body,
  }) {
    return _request(
      () => _client.post(
        Uri.parse(url),
        body: _encodeBody(body),
        headers: headers,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // PUT
  // ---------------------------------------------------------------------------

  @override
  Future<dynamic> put(
    String url, {
    Map<String, String>? headers,
    required dynamic body,
  }) {
    return _request(
      () => _client.put(
        Uri.parse(url),
        body: _encodeBody(body),
        headers: headers,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // PATCH
  // ---------------------------------------------------------------------------

  @override
  Future<dynamic> patch(
    String url, {
    Map<String, String>? headers,
    required dynamic body,
  }) {
    return _request(
      () => _client.patch(
        Uri.parse(url),
        body: _encodeBody(body),
        headers: headers,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // DELETE
  // ---------------------------------------------------------------------------

  @override
  Future<dynamic> delete(String url, {Map<String, String>? headers}) {
    return _request(() => _client.delete(Uri.parse(url), headers: headers));
  }
}

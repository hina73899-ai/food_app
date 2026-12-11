class AppException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const AppException(this.message, {this.statusCode, this.data});

  @override
  String toString() => message;
}

// ---------------------------------------------------------------------------
// NETWORK / CONNECTION EXCEPTIONS
// ---------------------------------------------------------------------------

class NetworkException extends AppException {
  const NetworkException(super.message, {super.data});
}

class RequestTimeoutException extends NetworkException {
  const RequestTimeoutException([
    super.message = 'Request timed out. Please try again.',
  ]);
}

class ConnectionException extends NetworkException {
  const ConnectionException([
    super.message = 'Unable to connect to the server.',
  ]);
}

class CertificateException extends NetworkException {
  const CertificateException([
    super.message = 'Secure connection to the server failed.',
  ]);
}

class CancelledException extends NetworkException {
  const CancelledException([super.message = 'Request was cancelled.']);
}

class NetworkAuthenticationException extends NetworkException {
  const NetworkAuthenticationException([
    super.message = 'Network authentication is required.',
  ]);
}

// ---------------------------------------------------------------------------
// CLIENT EXCEPTIONS - 4xx
// ---------------------------------------------------------------------------

class ClientException extends AppException {
  const ClientException(super.message, {super.statusCode, super.data});
}

class BadRequestException extends ClientException {
  const BadRequestException([super.message = 'Bad request.'])
    : super(statusCode: 400);
}

class AuthenticationException extends ClientException {
  const AuthenticationException([super.message = 'Authentication required.'])
    : super(statusCode: 401);
}

class PaymentRequiredException extends ClientException {
  const PaymentRequiredException([super.message = 'Payment is required.'])
    : super(statusCode: 402);
}

class AuthorizationException extends ClientException {
  const AuthorizationException([
    super.message = 'You do not have permission to perform this action.',
  ]) : super(statusCode: 403);
}

class NotFoundException extends ClientException {
  const NotFoundException([
    super.message = 'The requested resource was not found.',
  ]) : super(statusCode: 404);
}

class MethodNotAllowedException extends ClientException {
  const MethodNotAllowedException([
    super.message = 'This HTTP method is not allowed.',
  ]) : super(statusCode: 405);
}

class NotAcceptableException extends ClientException {
  const NotAcceptableException([
    super.message = 'The requested response format is not acceptable.',
  ]) : super(statusCode: 406);
}

class ProxyAuthenticationException extends ClientException {
  const ProxyAuthenticationException([
    super.message = 'Proxy authentication is required.',
  ]) : super(statusCode: 407);
}

class HttpRequestTimeoutException extends ClientException {
  const HttpRequestTimeoutException([
    super.message = 'The server timed out waiting for the request.',
  ]) : super(statusCode: 408);
}

class ConflictException extends ClientException {
  const ConflictException([
    super.message = 'The request conflicts with the current server state.',
  ]) : super(statusCode: 409);
}

class GoneException extends ClientException {
  const GoneException([
    super.message = 'The requested resource is no longer available.',
  ]) : super(statusCode: 410);
}

class LengthRequiredException extends ClientException {
  const LengthRequiredException([
    super.message = 'The Content-Length header is required.',
  ]) : super(statusCode: 411);
}

class PreconditionFailedException extends ClientException {
  const PreconditionFailedException([
    super.message = 'The request precondition failed.',
  ]) : super(statusCode: 412);
}

class ContentTooLargeException extends ClientException {
  const ContentTooLargeException([
    super.message = 'The request content is too large.',
  ]) : super(statusCode: 413);
}

class UriTooLongException extends ClientException {
  const UriTooLongException([super.message = 'The requested URI is too long.'])
    : super(statusCode: 414);
}

class UnsupportedMediaTypeException extends ClientException {
  const UnsupportedMediaTypeException([
    super.message = 'The requested media type is not supported.',
  ]) : super(statusCode: 415);
}

class RangeNotSatisfiableException extends ClientException {
  const RangeNotSatisfiableException([
    super.message = 'The requested range cannot be satisfied.',
  ]) : super(statusCode: 416);
}

class ExpectationFailedException extends ClientException {
  const ExpectationFailedException([
    super.message = 'The request expectation could not be met.',
  ]) : super(statusCode: 417);
}

class TeapotException extends ClientException {
  const TeapotException([
    super.message = 'The server refuses to brew coffee with a teapot.',
  ]) : super(statusCode: 418);
}

class MisdirectedRequestException extends ClientException {
  const MisdirectedRequestException([
    super.message = 'The request was directed to an incorrect server.',
  ]) : super(statusCode: 421);
}

class UnprocessableContentException extends ClientException {
  const UnprocessableContentException([
    super.message = 'The submitted data could not be processed.',
  ]) : super(statusCode: 422);
}

class LockedException extends ClientException {
  const LockedException([super.message = 'The requested resource is locked.'])
    : super(statusCode: 423);
}

class FailedDependencyException extends ClientException {
  const FailedDependencyException([
    super.message = 'The request failed because of a previous request.',
  ]) : super(statusCode: 424);
}

class TooEarlyException extends ClientException {
  const TooEarlyException([
    super.message = 'The server refused to process this request yet.',
  ]) : super(statusCode: 425);
}

class UpgradeRequiredException extends ClientException {
  const UpgradeRequiredException([
    super.message = 'A different HTTP protocol version is required.',
  ]) : super(statusCode: 426);
}

class PreconditionRequiredException extends ClientException {
  const PreconditionRequiredException([
    super.message = 'A request precondition is required.',
  ]) : super(statusCode: 428);
}

class RateLimitException extends ClientException {
  const RateLimitException([
    super.message = 'Too many requests. Please try again later.',
  ]) : super(statusCode: 429);
}

class RequestHeaderFieldsTooLargeException extends ClientException {
  const RequestHeaderFieldsTooLargeException([
    super.message = 'Request headers are too large.',
  ]) : super(statusCode: 431);
}

class LegalRestrictionException extends ClientException {
  const LegalRestrictionException([
    super.message = 'The requested resource is unavailable for legal reasons.',
  ]) : super(statusCode: 451);
}

// ---------------------------------------------------------------------------
// REDIRECTION EXCEPTIONS - 3xx
// ---------------------------------------------------------------------------

class RedirectException extends AppException {
  const RedirectException(super.message, {super.statusCode, super.data});
}

class MultipleChoicesException extends RedirectException {
  const MultipleChoicesException([
    super.message = 'Multiple resource choices are available.',
  ]) : super(statusCode: 300);
}

class MovedPermanentlyException extends RedirectException {
  const MovedPermanentlyException([
    super.message = 'The requested resource has moved permanently.',
  ]) : super(statusCode: 301);
}

class FoundException extends RedirectException {
  const FoundException([
    super.message = 'The requested resource is temporarily located elsewhere.',
  ]) : super(statusCode: 302);
}

class SeeOtherException extends RedirectException {
  const SeeOtherException([
    super.message = 'See another resource for the requested result.',
  ]) : super(statusCode: 303);
}

class NotModifiedException extends RedirectException {
  const NotModifiedException([
    super.message = 'The resource has not been modified.',
  ]) : super(statusCode: 304);
}

class UseProxyException extends RedirectException {
  const UseProxyException([
    super.message = 'The requested resource must be accessed through a proxy.',
  ]) : super(statusCode: 305);
}

class TemporaryRedirectException extends RedirectException {
  const TemporaryRedirectException([
    super.message = 'The resource has been temporarily redirected.',
  ]) : super(statusCode: 307);
}

class PermanentRedirectException extends RedirectException {
  const PermanentRedirectException([
    super.message = 'The resource has been permanently redirected.',
  ]) : super(statusCode: 308);
}

// ---------------------------------------------------------------------------
// SERVER EXCEPTIONS - 5xx
// ---------------------------------------------------------------------------

class ServerException extends AppException {
  const ServerException(super.message, {super.statusCode, super.data});
}

class InternalServerException extends ServerException {
  const InternalServerException([super.message = 'Internal server error.'])
    : super(statusCode: 500);
}

class NotImplementedException extends ServerException {
  const NotImplementedException([
    super.message = 'This functionality is not implemented by the server.',
  ]) : super(statusCode: 501);
}

class BadGatewayException extends ServerException {
  const BadGatewayException([
    super.message =
        'The server received an invalid response from an upstream server.',
  ]) : super(statusCode: 502);
}

class ServiceUnavailableException extends ServerException {
  const ServiceUnavailableException([
    super.message = 'The service is temporarily unavailable.',
  ]) : super(statusCode: 503);
}

class GatewayTimeoutException extends ServerException {
  const GatewayTimeoutException([
    super.message = 'The upstream server took too long to respond.',
  ]) : super(statusCode: 504);
}

class HttpVersionNotSupportedException extends ServerException {
  const HttpVersionNotSupportedException([
    super.message = 'The HTTP version is not supported by the server.',
  ]) : super(statusCode: 505);
}

class VariantAlsoNegotiatesException extends ServerException {
  const VariantAlsoNegotiatesException([
    super.message = 'The server has an internal content negotiation error.',
  ]) : super(statusCode: 506);
}

class InsufficientStorageException extends ServerException {
  const InsufficientStorageException([
    super.message =
        'The server does not have enough storage to complete the request.',
  ]) : super(statusCode: 507);
}

class LoopDetectedException extends ServerException {
  const LoopDetectedException([
    super.message = 'The server detected an infinite processing loop.',
  ]) : super(statusCode: 508);
}

class NotExtendedException extends ServerException {
  const NotExtendedException([
    super.message = 'The requested HTTP extension is not supported.',
  ]) : super(statusCode: 510);
}

// ---------------------------------------------------------------------------
// RESPONSE / PARSING EXCEPTIONS
// ---------------------------------------------------------------------------

class ParseException extends AppException {
  const ParseException(super.message, {super.data});
}

class ResponseException extends AppException {
  const ResponseException(super.message, {super.statusCode, super.data});
}

class UnknownException extends AppException {
  const UnknownException([
    super.message = 'Something went wrong. Please try again.',
  ]);
}

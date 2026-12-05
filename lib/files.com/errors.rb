# frozen_string_literal: true

module Files
  class Error < StandardError
    attr_accessor :response
    attr_reader :code, :http_body, :http_headers, :http_status, :json_body, :message, :request_id

    def initialize(message = nil, http_status: nil, http_body: nil, json_body: nil, http_headers: nil, code: nil)
      @message = message
      @http_status = http_status
      @http_body = http_body
      @http_headers = http_headers || {}
      @json_body = json_body
      @code = code

      super(message)
    end

    def to_s
      @message
    end
  end

  class APIConnectionError < Error; end
  class AuthenticationError < Error; end
  class InvalidParameterError < Error; end
  class MissingParameterError < Error; end
  class NotImplementedError < Error; end

  class APIError < Error
    attr_reader :detail, :error, :errors, :http_code, :instance, :model_errors, :title, :type, :data

    def initialize(message = nil, **kwargs)
      @detail = kwargs.dig(:json_body, :detail)
      @error = kwargs.dig(:json_body, :error)
      @errors = kwargs.dig(:json_body, :errors)
      @http_code = kwargs.dig(:json_body, :'http-code')
      @instance = kwargs.dig(:json_body, :instance)
      @model_errors = kwargs.dig(:json_body, :model_errors)
      @title = kwargs.dig(:json_body, :title)
      @type = kwargs.dig(:json_body, :type)
      @data = kwargs.dig(:json_body, :data)

      super(message, **kwargs)
    end
  end

  class BadRequestError < APIError; end
  class AgentUpgradeRequiredError < BadRequestError; end
  class AttachmentTooLargeError < BadRequestError; end
  class CannotDownloadDirectoryError < BadRequestError; end
  class CantMoveWithMultipleLocationsError < BadRequestError; end
  class DatetimeParseError < BadRequestError; end
  class DestinationSameError < BadRequestError; end
  class DestinationSiteMismatchError < BadRequestError; end
  class DoesNotSupportSortingError < BadRequestError; end
  class FolderMustNotBeAFileError < BadRequestError; end
  class FoldersNotAllowedError < BadRequestError; end
  class InternalGeneralErrorError < BadRequestError; end
  class InvalidBodyError < BadRequestError; end
  class InvalidCursorError < BadRequestError; end
  class InvalidCursorTypeForSortError < BadRequestError; end
  class InvalidEtagsError < BadRequestError; end
  class InvalidFilterAliasCombinationError < BadRequestError; end
  class InvalidFilterFieldError < BadRequestError; end
  class InvalidFilterParamError < BadRequestError; end
  class InvalidFilterParamFormatError < BadRequestError; end
  class InvalidFilterParamValueError < BadRequestError; end
  class InvalidInputEncodingError < BadRequestError; end
  class InvalidInterfaceError < BadRequestError; end
  class InvalidOauthProviderError < BadRequestError; end
  class InvalidPathError < BadRequestError; end
  class InvalidReturnToUrlError < BadRequestError; end
  class InvalidSearchQueryError < BadRequestError; end
  class InvalidSortFieldError < BadRequestError; end
  class InvalidSortFilterCombinationError < BadRequestError; end
  class InvalidUploadOffsetError < BadRequestError; end
  class InvalidUploadPartGapError < BadRequestError; end
  class InvalidUploadPartSizeError < BadRequestError; end
  class InvalidWorkspaceIdHeaderError < BadRequestError; end
  class MethodNotAllowedError < BadRequestError; end
  class MultipleSortParamsNotAllowedError < BadRequestError; end
  class NoValidInputParamsError < BadRequestError; end
  class OffsetUploadNotAllowedWithMalwareScanningError < BadRequestError; end
  class PartNumberTooLargeError < BadRequestError; end
  class PathCannotHaveTrailingWhitespaceError < BadRequestError; end
  class ReauthenticationNeededFieldsError < BadRequestError; end
  class RequestBodyTooLargeError < BadRequestError; end
  class RequestParamsContainInvalidCharacterError < BadRequestError; end
  class RequestParamsInvalidError < BadRequestError; end
  class RequestParamsRequiredError < BadRequestError; end
  class SearchAllOnChildPathError < BadRequestError; end
  class SearchQueryTooShortError < BadRequestError; end
  class UnrecognizedSortIndexError < BadRequestError; end
  class UnsupportedHttpResponseFormatError < BadRequestError; end
  class UnsupportedMediaTypeError < BadRequestError; end
  class UserIdInvalidError < BadRequestError; end
  class UserIdOnUserEndpointError < BadRequestError; end
  class UserRequiredError < BadRequestError; end

  class NotAuthenticatedError < APIError; end
  class AdditionalAuthenticationRequiredError < NotAuthenticatedError; end
  class ApiKeySessionsNotSupportedError < NotAuthenticatedError; end
  class AuthenticationRequiredError < NotAuthenticatedError; end
  class BundleRegistrationCodeFailedError < NotAuthenticatedError; end
  class InboxRegistrationCodeFailedError < NotAuthenticatedError; end
  class InvalidCredentialsError < NotAuthenticatedError; end
  class InvalidOauthError < NotAuthenticatedError; end
  class InvalidOrExpiredCodeError < NotAuthenticatedError; end
  class InvalidSessionError < NotAuthenticatedError; end
  class InvalidUsernameOrPasswordError < NotAuthenticatedError; end
  class LockedOutError < NotAuthenticatedError; end
  class LockoutRegionMismatchError < NotAuthenticatedError; end
  class OneTimePasswordIncorrectError < NotAuthenticatedError; end
  class TwoFactorAuthenticationErrorError < NotAuthenticatedError; end
  class TwoFactorAuthenticationSetupExpiredError < NotAuthenticatedError; end

  class NotAuthorizedError < APIError; end
  class ApiKeyIsDisabledError < NotAuthorizedError; end
  class ApiKeyIsPathRestrictedError < NotAuthorizedError; end
  class ApiKeyOnlyForDesktopAppError < NotAuthorizedError; end
  class ApiKeyOnlyForFileOperationsError < NotAuthorizedError; end
  class ApiKeyOnlyForMobileAppError < NotAuthorizedError; end
  class ApiKeyOnlyForOfficeIntegrationError < NotAuthorizedError; end
  class BillingInformationHiddenError < NotAuthorizedError; end
  class BillingPermissionRequiredError < NotAuthorizedError; end
  class BundleMaximumUsesReachedError < NotAuthorizedError; end
  class BundlePermissionRequiredError < NotAuthorizedError; end
  class CannotAdministerHigherLevelUserError < NotAuthorizedError; end
  class CannotLoginWhileUsingKeyError < NotAuthorizedError; end
  class CantActForOtherUserError < NotAuthorizedError; end
  class ContactAdminForPasswordChangeHelpError < NotAuthorizedError; end
  class FilesAgentFailedAuthorizationError < NotAuthorizedError; end
  class FolderAdminOrBillingPermissionRequiredError < NotAuthorizedError; end
  class FolderAdminPermissionRequiredError < NotAuthorizedError; end
  class ForbiddenError < NotAuthorizedError; end
  class FullPermissionRequiredError < NotAuthorizedError; end
  class HistoryPermissionRequiredError < NotAuthorizedError; end
  class InAppAiAssistantUnavailableError < NotAuthorizedError; end
  class InsufficientPermissionForParamsError < NotAuthorizedError; end
  class InsufficientPermissionForSiteError < NotAuthorizedError; end
  class MoverAccessDeniedError < NotAuthorizedError; end
  class MoverPackageRequiredError < NotAuthorizedError; end
  class MustAuthenticateWithApiKeyError < NotAuthorizedError; end
  class NeedAdminPermissionForInboxError < NotAuthorizedError; end
  class NonAdminsMustQueryByFolderOrPathError < NotAuthorizedError; end
  class NotAllowedToCreateBundleError < NotAuthorizedError; end
  class NotEnqueuableSyncError < NotAuthorizedError; end
  class PasswordChangeNotRequiredError < NotAuthorizedError; end
  class PasswordChangeRequiredError < NotAuthorizedError; end
  class PaymentMethodErrorError < NotAuthorizedError; end
  class PreviewOnlyPermissionCannotDownloadError < NotAuthorizedError; end
  class ReadOnlySessionError < NotAuthorizedError; end
  class ReadPermissionRequiredError < NotAuthorizedError; end
  class ReauthenticationFailedError < NotAuthorizedError; end
  class ReauthenticationFailedFinalError < NotAuthorizedError; end
  class ReauthenticationNeededActionError < NotAuthorizedError; end
  class RecaptchaFailedError < NotAuthorizedError; end
  class RemoteDesktopDebugLoggingDisabledError < NotAuthorizedError; end
  class RootFolderBehaviorSiteAdminRequiredError < NotAuthorizedError; end
  class RootFolderBehaviorSkipSiteAdminRequiredError < NotAuthorizedError; end
  class SelfManagedRequiredError < NotAuthorizedError; end
  class SiteAdminOrPartnerAdminPermissionRequiredError < NotAuthorizedError; end
  class SiteAdminOrWorkspaceAdminOrFolderAdminPermissionRequiredError < NotAuthorizedError; end
  class SiteAdminOrWorkspaceAdminOrPartnerAdminOrFolderAdminPermissionRequiredError < NotAuthorizedError; end
  class SiteAdminOrWorkspaceAdminOrPartnerAdminPermissionRequiredError < NotAuthorizedError; end
  class SiteAdminOrWorkspaceAdminPermissionRequiredError < NotAuthorizedError; end
  class SiteAdminRequiredError < NotAuthorizedError; end
  class SiteFilesAreImmutableError < NotAuthorizedError; end
  class TwoFactorAuthenticationRequiredError < NotAuthorizedError; end
  class UserIdWithoutSiteAdminError < NotAuthorizedError; end
  class WriteAndBundlePermissionRequiredError < NotAuthorizedError; end
  class WritePermissionRequiredError < NotAuthorizedError; end

  class NotFoundError < APIError; end
  class ApiKeyNotFoundError < NotFoundError; end
  class BundlePathNotFoundError < NotFoundError; end
  class BundleRegistrationNotFoundError < NotFoundError; end
  class CodeNotFoundError < NotFoundError; end
  class FileNotFoundError < NotFoundError; end
  class FileUploadNotFoundError < NotFoundError; end
  class GroupNotFoundError < NotFoundError; end
  class InboxNotFoundError < NotFoundError; end
  class NestedNotFoundError < NotFoundError; end
  class PlanNotFoundError < NotFoundError; end
  class SiteNotFoundError < NotFoundError; end
  class UserNotFoundError < NotFoundError; end

  class ProcessingFailureError < APIError; end
  class AgentPushUpdateBlockedError < ProcessingFailureError; end
  class AgentUnavailableError < ProcessingFailureError; end
  class AiTaskCannotBeRunManuallyError < ProcessingFailureError; end
  class AlreadyCompletedError < ProcessingFailureError; end
  class AutomationCannotBeRunManuallyError < ProcessingFailureError; end
  class BehaviorNotAllowedOnRemoteServerError < ProcessingFailureError; end
  class BufferedUploadDisabledForThisDestinationError < ProcessingFailureError; end
  class BundleOnlyAllowsPreviewsError < ProcessingFailureError; end
  class BundleOperationRequiresSubfolderError < ProcessingFailureError; end
  class ConfigurationLockedPathError < ProcessingFailureError; end
  class CouldNotCreateParentError < ProcessingFailureError; end
  class DestinationExistsError < ProcessingFailureError; end
  class DestinationFolderLimitedError < ProcessingFailureError; end
  class DestinationParentConflictError < ProcessingFailureError; end
  class DestinationParentDoesNotExistError < ProcessingFailureError; end
  class ExceededRuntimeLimitError < ProcessingFailureError; end
  class ExpectationAlreadyHasOpenWindowError < ProcessingFailureError; end
  class ExpectationNotManualTriggerError < ProcessingFailureError; end
  class ExpiredPrivateKeyError < ProcessingFailureError; end
  class ExpiredPublicKeyError < ProcessingFailureError; end
  class ExportFailureError < ProcessingFailureError; end
  class ExportNotReadyError < ProcessingFailureError; end
  class FailedToChangePasswordError < ProcessingFailureError; end
  class FileLockedError < ProcessingFailureError; end
  class FileNotUploadedError < ProcessingFailureError; end
  class FilePendingProcessingError < ProcessingFailureError; end
  class FileProcessingErrorError < ProcessingFailureError; end
  class FileTooBigToDecryptError < ProcessingFailureError; end
  class FileTooBigToEncryptError < ProcessingFailureError; end
  class FileUploadedToWrongRegionError < ProcessingFailureError; end
  class FilenameTooLongError < ProcessingFailureError; end
  class FolderLockedError < ProcessingFailureError; end
  class FolderNotEmptyError < ProcessingFailureError; end
  class HistoryUnavailableError < ProcessingFailureError; end
  class InvalidBundleCodeError < ProcessingFailureError; end
  class InvalidFileTypeError < ProcessingFailureError; end
  class InvalidFilenameError < ProcessingFailureError; end
  class InvalidPriorityColorError < ProcessingFailureError; end
  class InvalidRangeError < ProcessingFailureError; end
  class InvalidSiteError < ProcessingFailureError; end
  class InvalidZipFileError < ProcessingFailureError; end
  class MetadataNotSupportedOnRemotesError < ProcessingFailureError; end
  class ModelSaveErrorError < ProcessingFailureError; end
  class MultipleProcessingErrorsError < ProcessingFailureError; end
  class PathTooLongError < ProcessingFailureError; end
  class RecipientAlreadySharedError < ProcessingFailureError; end
  class RemoteEntryReadOnlyError < ProcessingFailureError; end
  class RemoteServerErrorError < ProcessingFailureError; end
  class ResourceBelongsToParentSiteError < ProcessingFailureError; end
  class ResourceLockedError < ProcessingFailureError; end
  class SearchTimedOutError < ProcessingFailureError; end
  class SubfolderLockedError < ProcessingFailureError; end
  class SyncInProgressError < ProcessingFailureError; end
  class TwoFactorAuthenticationCodeAlreadySentError < ProcessingFailureError; end
  class TwoFactorAuthenticationCountryBlacklistedError < ProcessingFailureError; end
  class TwoFactorAuthenticationGeneralErrorError < ProcessingFailureError; end
  class TwoFactorAuthenticationMethodUnsupportedErrorError < ProcessingFailureError; end
  class TwoFactorAuthenticationUnsubscribedRecipientError < ProcessingFailureError; end
  class UpdatesNotAllowedForRemotesError < ProcessingFailureError; end

  class RateLimitedError < APIError; end
  class DuplicateShareRecipientError < RateLimitedError; end
  class FilesNativeStorageOverloadedError < RateLimitedError; end
  class ReauthenticationRateLimitedError < RateLimitedError; end
  class TooManyConcurrentLoginsError < RateLimitedError; end
  class TooManyConcurrentRequestsError < RateLimitedError; end
  class TooManyLoginAttemptsError < RateLimitedError; end
  class TooManyRequestsError < RateLimitedError; end
  class TooManySharesError < RateLimitedError; end

  class ServiceUnavailableError < APIError; end
  class AutomationsUnavailableError < ServiceUnavailableError; end
  class LockOperationBusyError < ServiceUnavailableError; end
  class MigrationInProgressError < ServiceUnavailableError; end
  class SearchUnavailableError < ServiceUnavailableError; end
  class SiteDisabledError < ServiceUnavailableError; end
  class UploadsUnavailableError < ServiceUnavailableError; end

  class SiteConfigurationError < APIError; end
  class AccountAlreadyExistsError < SiteConfigurationError; end
  class AccountOverdueError < SiteConfigurationError; end
  class NoAccountForSiteError < SiteConfigurationError; end
  class SiteWasRemovedError < SiteConfigurationError; end
  class TrialExpiredError < SiteConfigurationError; end
  class TrialLockedError < SiteConfigurationError; end
  class UserRequestsEnabledRequiredError < SiteConfigurationError; end
end

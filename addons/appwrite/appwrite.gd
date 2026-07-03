extends Node
## [img width=32]res://addons/appwrite/icon.svg[/img] Appwrite backend as a service cuts up to 70% of the time and costs required for building a modern application. We abstract and simplify common development tasks behind a REST APIs, to help you develop your app in a fast and secure way. For full API documentation and tutorials go to [https://appwrite.io/docs](https://appwrite.io/docs)

signal on_progress(progress: float, total_size: int, uploaded_size: int)

# Internal classes for type hinting
const _ACCOUNT = preload("services/account.gd")
const _APPS = preload("services/apps.gd")
const _AVATARS = preload("services/avatars.gd")
const _DATABASES = preload("services/databases.gd")
const _FUNCTIONS = preload("services/functions.gd")
const _GRAPHQL = preload("services/graphql.gd")
const _LOCALE = preload("services/locale.gd")
const _MESSAGING = preload("services/messaging.gd")
const _OAUTH2 = preload("services/oauth2.gd")
const _PRESENCES = preload("services/presences.gd")
const _STORAGE = preload("services/storage.gd")
const _TABLESDB = preload("services/tables_db.gd")
const _TEAMS = preload("services/teams.gd")

var _client := preload("utils/client.gd").new()
var account : _ACCOUNT = _ACCOUNT.new(_client) ## The Account service allows you to authenticate and manage a user account.
var apps : _APPS = _APPS.new(_client) ## No description is provided
var avatars : _AVATARS = _AVATARS.new(_client) ## The Avatars service aims to help you complete everyday tasks related to your app image, icons, and avatars.
var databases : _DATABASES = _DATABASES.new(_client) ## The Databases service allows you to create structured collections of documents, query and filter lists of documents
var functions : _FUNCTIONS = _FUNCTIONS.new(_client) ## The Functions Service allows you view, create and manage your Cloud Functions.
var graphql : _GRAPHQL = _GRAPHQL.new(_client) ## The GraphQL API allows you to query and mutate your Appwrite server using GraphQL.
var locale : _LOCALE = _LOCALE.new(_client) ## The Locale service allows you to customize your app based on your users&#039; location.
var messaging : _MESSAGING = _MESSAGING.new(_client) ## The Messaging service allows you to send messages to any provider type (SMTP, push notification, SMS, etc.).
var oauth2 : _OAUTH2 = _OAUTH2.new(_client) ## The OAuth2 service allows you to authorize apps and issue standards-based OAuth2 and OpenID Connect tokens.
var presences : _PRESENCES = _PRESENCES.new(_client) ## No description is provided
var storage : _STORAGE = _STORAGE.new(_client) ## The Storage service allows you to manage your project files.
var tablesDB : _TABLESDB = _TABLESDB.new(_client) ## No description is provided
var teams : _TEAMS = _TEAMS.new(_client) ## The Teams service allows you to group users of your project and to enable them to share read and write access to your project resources

# Exposing the Enums
const AUTHENTICATORTYPE = preload("enums/authenticator_type.gd")
const AUTHENTICATIONFACTOR = preload("enums/authentication_factor.gd")
const OAUTHPROVIDER = preload("enums/o_auth_provider.gd")
const BROWSER = preload("enums/browser.gd")
const CREDITCARD = preload("enums/credit_card.gd")
const FLAG = preload("enums/flag.gd")
const BROWSERTHEME = preload("enums/browser_theme.gd")
const TIMEZONE = preload("enums/timezone.gd")
const BROWSERPERMISSION = preload("enums/browser_permission.gd")
const IMAGEFORMAT = preload("enums/image_format.gd")
const EXECUTIONMETHOD = preload("enums/execution_method.gd")
const IMAGEGRAVITY = preload("enums/image_gravity.gd")
const EXECUTIONTRIGGER = preload("enums/execution_trigger.gd")
const EXECUTIONSTATUS = preload("enums/execution_status.gd")

func _ready() -> void:
    _client.on_progress.connect(func(p, t, c): on_progress.emit(p, t, c))
    var path = "res://.env"
    if not FileAccess.file_exists(path):
        return

    var file = FileAccess.open(path, FileAccess.READ)
    if file == null:
        push_error("Failed to open env file: %s" % path)
        return

    while not file.eof_reached():
        var line = file.get_line().strip_edges()
        if line.is_empty() or line.begins_with("#"):
            continue

        var parts = line.split("=", true, 1)
        if parts.size() != 2:
            continue

        var key = parts[0].strip_edges()
        var value = parts[1].strip_edges()

        # Remove quotes if present
        if (value.begins_with("\"") and value.ends_with("\"")) or (value.begins_with("'") and value.ends_with("'")):
            value = value.substr(1, value.length() - 2)

        _apply_env(key, value)

    file = null

## Your project ID
func set_project(value: String) -> Appwrite:
    _client.set_project(value)
    return self

## Your secret JSON Web Token
func set_jwt(value: String) -> Appwrite:
    _client.set_jwt(value)
    return self

func set_locale(value: String) -> Appwrite:
    _client.set_locale(value)
    return self

## The user session to authenticate with
func set_session(value: String) -> Appwrite:
    _client.set_session(value)
    return self

## Your secret dev API key
func set_dev_key(value: String) -> Appwrite:
    _client.set_dev_key(value)
    return self

## The user cookie to authenticate with. Used by SDKs that forward an incoming Cookie header in server-side runtimes.
func set_cookie(value: String) -> Appwrite:
    _client.set_cookie(value)
    return self

## Impersonate a user by ID
func set_impersonate_user_id(value: String) -> Appwrite:
    _client.set_impersonate_user_id(value)
    return self

## Impersonate a user by email
func set_impersonate_user_email(value: String) -> Appwrite:
    _client.set_impersonate_user_email(value)
    return self

## Impersonate a user by phone
func set_impersonate_user_phone(value: String) -> Appwrite:
    _client.set_impersonate_user_phone(value)
    return self

## Set self signed status
func set_self_signed(status: bool = true) -> Appwrite:
    _client.set_self_signed(status)
    return self

## Set the endpoint
func set_endpoint(endpoint: String) -> Variant:
    var res = _client.set_endpoint(endpoint)
    if res is AppwriteException:
        return res
    return self

## Add a header
func add_header(key: String, value: String) -> Appwrite:
    _client.add_header(key, value)    
    return self

## Get all headers
func get_headers() -> Dictionary:
    return _client.get_headers()

func _apply_env(key: String, value: String) -> void:
    match key:
        "APPWRITE_ENDPOINT":
            var err = _client.set_endpoint(value)
            if err is AppwriteException:
                push_error("Appwrite Error (%s): %s" % [err.type, err.message])
        "APPWRITE_SELF_SIGNED":
            _client.set_self_signed(value.to_lower() == "true")
        "APPWRITE_PROJECT":
            _client.set_project(value)
        "APPWRITE_JWT":
            _client.set_jwt(value)
        "APPWRITE_LOCALE":
            _client.set_locale(value)
        "APPWRITE_SESSION":
            _client.set_session(value)
        "APPWRITE_DEVKEY":
            _client.set_dev_key(value)
        "APPWRITE_COOKIE":
            _client.set_cookie(value)
        "APPWRITE_IMPERSONATEUSERID":
            _client.set_impersonate_user_id(value)
        "APPWRITE_IMPERSONATEUSEREMAIL":
            _client.set_impersonate_user_email(value)
        "APPWRITE_IMPERSONATEUSERPHONE":
            _client.set_impersonate_user_phone(value)

## Ping Appwrite Server for testing connection
func ping() -> Variant:
    var response = await _client.call_api('GET', '/ping')
    
    if response.statusCode == 0:
        var error_msg = response.get("error", "Unknown error")
        push_error("Appwrite Network Error: %s" % error_msg)
        return AppwriteException.new(error_msg, 0, "network_error", "")

    if response.statusCode >= 400:
        var message = ""
        var code = response.statusCode
        var type = ""
        var response_str = ""
        if response.get("body") is Dictionary:
            message = response.body.get("message", "")
            code = response.body.get("code", response.statusCode)
            type = response.body.get("type", "")
            response_str = str(response.body)
        elif response.has("error"):
            message = str(response.get("error", ""))
            response_str = message
        else:
            message = str(response.get("body", ""))
            response_str = str(response.get("body", ""))
        
        push_error("Appwrite Error (%s): %s" % [type, message])
        return AppwriteException.new(message, code, type, response_str)

    return response.get('body', {})
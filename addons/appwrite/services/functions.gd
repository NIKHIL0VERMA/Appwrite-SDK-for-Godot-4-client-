extends "../utils/service.gd"
## The Functions Service allows you view, create and manage your Cloud Functions.


## Get a list of all the current user function execution logs. You can use the query params to filter your results.[br]
##[br]
## Parameters:[br]
## - [param function_id] [String]: Function ID.[br]
## - [param queries] [Array]: Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: trigger, status, responseStatusCode, duration, requestMethod, requestPath, deploymentId[br]
## - [param total] [bool]: When set to false, the total count returned will be 0 and will not be calculated.[br]
##[br]
## Returns:[br]
## - [AppwriteExecutionList] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func list_executions(function_id: String, queries: Variant = null, total: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if queries != null and not queries is Array:
        return AppwriteException.new("Invalid type for parameter 'queries'. Expected Array.", 0, "argument_error", "")
    if total != null and not total is bool:
        return AppwriteException.new("Invalid type for parameter 'total'. Expected bool.", 0, "argument_error", "")

    var _path := '/functions/{functionId}/executions'
    _path = _path.replace('{functionId}', function_id.uri_encode())

    var _params := {}
    if queries != null:
        _params['queries'] = queries
    if total != null:
        _params['total'] = total

    var _headers := {
        'accept': 'application/json',
    }

    var model_script = AppwriteExecutionList


    return await _call('get', _path, _headers, _params, model_script)


## Trigger a function execution. The returned object will return you the current execution status. You can ping the `Get Execution` endpoint to get updates on the current execution status. Once this endpoint is called, your function execution process will start asynchronously.[br]
##[br]
## Parameters:[br]
## - [param function_id] [String]: Function ID.[br]
## - [param body] [String]: HTTP body of execution. Default value is empty string.[br]
## - [param async] [bool]: Execute code in the background. Default value is false.[br]
## - [param path] [String]: HTTP path of execution. Path can include query params. Default value is /[br]
## - [param method] [String]: HTTP method of execution. Default value is POST.[br]
## - [param headers] [Dictionary]: HTTP headers of execution. Defaults to empty.[br]
## - [param scheduled_at] [String]: Scheduled execution time in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. DateTime value must be in future with precision in minutes.[br]
##[br]
## Returns:[br]
## - [AppwriteExecution] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func create_execution(function_id: String, body: Variant = null, async: Variant = null, path: Variant = null, method: Variant = null, headers: Variant = null, scheduled_at: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if body != null and not body is String:
        return AppwriteException.new("Invalid type for parameter 'body'. Expected String.", 0, "argument_error", "")
    if async != null and not async is bool:
        return AppwriteException.new("Invalid type for parameter 'async'. Expected bool.", 0, "argument_error", "")
    if path != null and not path is String:
        return AppwriteException.new("Invalid type for parameter 'path'. Expected String.", 0, "argument_error", "")
    if method != null and not method is String:
        return AppwriteException.new("Invalid type for parameter 'method'. Expected String.", 0, "argument_error", "")
    if headers != null and not headers is Dictionary:
        return AppwriteException.new("Invalid type for parameter 'headers'. Expected Dictionary.", 0, "argument_error", "")
    if scheduled_at != null and not scheduled_at is String:
        return AppwriteException.new("Invalid type for parameter 'scheduled_at'. Expected String.", 0, "argument_error", "")

    var _path := '/functions/{functionId}/executions'
    _path = _path.replace('{functionId}', function_id.uri_encode())

    var _params := {}
    if body != null:
        _params['body'] = body
    if async != null:
        _params['async'] = async
    if path != null:
        _params['path'] = path
    if method != null:
        _params['method'] = method
    if headers != null:
        _params['headers'] = headers
    if scheduled_at != null:
        _params['scheduledAt'] = scheduled_at

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteExecution


    return await _call('post', _path, _headers, _params, model_script)


## Get a function execution log by its unique ID.[br]
##[br]
## Parameters:[br]
## - [param function_id] [String]: Function ID.[br]
## - [param execution_id] [String]: Execution ID.[br]
##[br]
## Returns:[br]
## - [AppwriteExecution] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func get_execution(function_id: String, execution_id: String) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional

    var _path := '/functions/{functionId}/executions/{executionId}'
    _path = _path.replace('{functionId}', function_id.uri_encode())
    _path = _path.replace('{executionId}', execution_id.uri_encode())

    var _params := {}

    var _headers := {
        'accept': 'application/json',
    }

    var model_script = AppwriteExecution


    return await _call('get', _path, _headers, _params, model_script)


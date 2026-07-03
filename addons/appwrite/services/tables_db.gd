extends "../utils/service.gd"
## Service class.


## List transactions across all databases.[br]
##[br]
## Parameters:[br]
## - [param queries] [Array]: Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries).[br]
##[br]
## Returns:[br]
## - [AppwriteTransactionList] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func list_transactions(queries: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if queries != null and not queries is Array:
        return AppwriteException.new("Invalid type for parameter 'queries'. Expected Array.", 0, "argument_error", "")

    var _path := '/tablesdb/transactions'

    var _params := {}
    if queries != null:
        _params['queries'] = queries

    var _headers := {
        'accept': 'application/json',
    }

    var model_script = AppwriteTransactionList


    return await _call('get', _path, _headers, _params, model_script)


## Create a new transaction.[br]
##[br]
## Parameters:[br]
## - [param ttl] [int]: Seconds before the transaction expires.[br]
##[br]
## Returns:[br]
## - [AppwriteTransaction] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func create_transaction(ttl: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if ttl != null and not ttl is int:
        return AppwriteException.new("Invalid type for parameter 'ttl'. Expected int.", 0, "argument_error", "")

    var _path := '/tablesdb/transactions'

    var _params := {}
    if ttl != null:
        _params['ttl'] = ttl

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteTransaction


    return await _call('post', _path, _headers, _params, model_script)


## Get a transaction by its unique ID.[br]
##[br]
## Parameters:[br]
## - [param transaction_id] [String]: Transaction ID.[br]
##[br]
## Returns:[br]
## - [AppwriteTransaction] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func get_transaction(transaction_id: String) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional

    var _path := '/tablesdb/transactions/{transactionId}'
    _path = _path.replace('{transactionId}', transaction_id.uri_encode())

    var _params := {}

    var _headers := {
        'accept': 'application/json',
    }

    var model_script = AppwriteTransaction


    return await _call('get', _path, _headers, _params, model_script)


## Update a transaction, to either commit or roll back its operations.[br]
##[br]
## Parameters:[br]
## - [param transaction_id] [String]: Transaction ID.[br]
## - [param commit] [bool]: Commit transaction?[br]
## - [param rollback] [bool]: Rollback transaction?[br]
##[br]
## Returns:[br]
## - [AppwriteTransaction] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func update_transaction(transaction_id: String, commit: Variant = null, rollback: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if commit != null and not commit is bool:
        return AppwriteException.new("Invalid type for parameter 'commit'. Expected bool.", 0, "argument_error", "")
    if rollback != null and not rollback is bool:
        return AppwriteException.new("Invalid type for parameter 'rollback'. Expected bool.", 0, "argument_error", "")

    var _path := '/tablesdb/transactions/{transactionId}'
    _path = _path.replace('{transactionId}', transaction_id.uri_encode())

    var _params := {}
    if commit != null:
        _params['commit'] = commit
    if rollback != null:
        _params['rollback'] = rollback

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteTransaction


    return await _call('patch', _path, _headers, _params, model_script)


## Delete a transaction by its unique ID.[br]
##[br]
## Parameters:[br]
## - [param transaction_id] [String]: Transaction ID.[br]
##[br]
## Returns:[br]
## - [Variant] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func delete_transaction(transaction_id: String) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional

    var _path := '/tablesdb/transactions/{transactionId}'
    _path = _path.replace('{transactionId}', transaction_id.uri_encode())

    var _params := {}

    var _headers := {
        'content-type': 'application/json',
    }

    var model_script = null


    return await _call('delete', _path, _headers, _params, model_script)


## Create multiple operations in a single transaction.[br]
##[br]
## Parameters:[br]
## - [param transaction_id] [String]: Transaction ID.[br]
## - [param operations] [Array]: Array of staged operations.[br]
##[br]
## Returns:[br]
## - [AppwriteTransaction] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func create_operations(transaction_id: String, operations: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if operations != null and not operations is Array:
        return AppwriteException.new("Invalid type for parameter 'operations'. Expected Array.", 0, "argument_error", "")

    var _path := '/tablesdb/transactions/{transactionId}/operations'
    _path = _path.replace('{transactionId}', transaction_id.uri_encode())

    var _params := {}
    if operations != null:
        _params['operations'] = operations

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteTransaction


    return await _call('post', _path, _headers, _params, model_script)


## Get a list of all the user&#039;s rows in a given table. You can use the query params to filter your results.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/products/databases/tables#create-table).[br]
## - [param queries] [Array]: Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.[br]
## - [param transaction_id] [String]: Transaction ID to read uncommitted changes within the transaction.[br]
## - [param total] [bool]: When set to false, the total count returned will be 0 and will not be calculated.[br]
## - [param ttl] [int]: TTL (seconds) for caching list responses. Responses are stored in an in-memory key-value cache, keyed per project, table, schema version (columns and indexes), caller authorization roles, and the exact query — so users with different permissions never share cached entries. Schema changes invalidate cached entries automatically; row writes do not, so choose a TTL you are comfortable serving as stale data. Set to 0 to disable caching. Must be between 0 and 86400 (24 hours).[br]
##[br]
## Returns:[br]
## - [AppwriteRowList] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func list_rows(database_id: String, table_id: String, queries: Variant = null, transaction_id: Variant = null, total: Variant = null, ttl: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if queries != null and not queries is Array:
        return AppwriteException.new("Invalid type for parameter 'queries'. Expected Array.", 0, "argument_error", "")
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")
    if total != null and not total is bool:
        return AppwriteException.new("Invalid type for parameter 'total'. Expected bool.", 0, "argument_error", "")
    if ttl != null and not ttl is int:
        return AppwriteException.new("Invalid type for parameter 'ttl'. Expected int.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())

    var _params := {}
    if queries != null:
        _params['queries'] = queries
    if transaction_id != null:
        _params['transactionId'] = transaction_id
    if total != null:
        _params['total'] = total
    if ttl != null:
        _params['ttl'] = ttl

    var _headers := {
        'accept': 'application/json',
    }

    var model_script = AppwriteRowList


    return await _call('get', _path, _headers, _params, model_script)


## Create a new Row. Before using this route, you should create a new table resource using either a [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable) API or directly from your database console.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable). Make sure to define columns before creating rows.[br]
## - [param row_id] [String]: Row ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.[br]
## - [param data] [Dictionary]: Row data as JSON object.[br]
## - [param permissions] [Array]: An array of permissions strings. By default, only the current user is granted all permissions. [Learn more about permissions](https://appwrite.io/docs/permissions).[br]
## - [param transaction_id] [String]: Transaction ID for staging the operation.[br]
##[br]
## Returns:[br]
## - [AppwriteRow] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func create_row(database_id: String, table_id: String, row_id: String, data: Dictionary, permissions: Variant = null, transaction_id: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if permissions != null and not permissions is Array:
        return AppwriteException.new("Invalid type for parameter 'permissions'. Expected Array.", 0, "argument_error", "")
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())

    var _params := {}
    _params['rowId'] = row_id
    _params['data'] = data
    if permissions != null:
        _params['permissions'] = permissions
    if transaction_id != null:
        _params['transactionId'] = transaction_id

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteRow


    return await _call('post', _path, _headers, _params, model_script)


## Get a row by its unique ID. This endpoint response returns a JSON object with the row data.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).[br]
## - [param row_id] [String]: Row ID.[br]
## - [param queries] [Array]: Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.[br]
## - [param transaction_id] [String]: Transaction ID to read uncommitted changes within the transaction.[br]
##[br]
## Returns:[br]
## - [AppwriteRow] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func get_row(database_id: String, table_id: String, row_id: String, queries: Variant = null, transaction_id: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if queries != null and not queries is Array:
        return AppwriteException.new("Invalid type for parameter 'queries'. Expected Array.", 0, "argument_error", "")
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())
    _path = _path.replace('{rowId}', row_id.uri_encode())

    var _params := {}
    if queries != null:
        _params['queries'] = queries
    if transaction_id != null:
        _params['transactionId'] = transaction_id

    var _headers := {
        'accept': 'application/json',
    }

    var model_script = AppwriteRow


    return await _call('get', _path, _headers, _params, model_script)


## Create or update a Row. Before using this route, you should create a new table resource using either a [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable) API or directly from your database console.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID.[br]
## - [param row_id] [String]: Row ID.[br]
## - [param data] [Dictionary]: Row data as JSON object. Include all required columns of the row to be created or updated.[br]
## - [param permissions] [Array]: An array of permissions strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).[br]
## - [param transaction_id] [String]: Transaction ID for staging the operation.[br]
##[br]
## Returns:[br]
## - [AppwriteRow] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func upsert_row(database_id: String, table_id: String, row_id: String, data: Variant = null, permissions: Variant = null, transaction_id: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if data != null and not data is Dictionary:
        return AppwriteException.new("Invalid type for parameter 'data'. Expected Dictionary.", 0, "argument_error", "")
    if permissions != null and not permissions is Array:
        return AppwriteException.new("Invalid type for parameter 'permissions'. Expected Array.", 0, "argument_error", "")
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())
    _path = _path.replace('{rowId}', row_id.uri_encode())

    var _params := {}
    if data != null:
        _params['data'] = data
    if permissions != null:
        _params['permissions'] = permissions
    if transaction_id != null:
        _params['transactionId'] = transaction_id

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteRow


    return await _call('put', _path, _headers, _params, model_script)


## Update a row by its unique ID. Using the patch method you can pass only specific fields that will get updated.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID.[br]
## - [param row_id] [String]: Row ID.[br]
## - [param data] [Dictionary]: Row data as JSON object. Include only columns and value pairs to be updated.[br]
## - [param permissions] [Array]: An array of permissions strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).[br]
## - [param transaction_id] [String]: Transaction ID for staging the operation.[br]
##[br]
## Returns:[br]
## - [AppwriteRow] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func update_row(database_id: String, table_id: String, row_id: String, data: Variant = null, permissions: Variant = null, transaction_id: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if data != null and not data is Dictionary:
        return AppwriteException.new("Invalid type for parameter 'data'. Expected Dictionary.", 0, "argument_error", "")
    if permissions != null and not permissions is Array:
        return AppwriteException.new("Invalid type for parameter 'permissions'. Expected Array.", 0, "argument_error", "")
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())
    _path = _path.replace('{rowId}', row_id.uri_encode())

    var _params := {}
    if data != null:
        _params['data'] = data
    if permissions != null:
        _params['permissions'] = permissions
    if transaction_id != null:
        _params['transactionId'] = transaction_id

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteRow


    return await _call('patch', _path, _headers, _params, model_script)


## Delete a row by its unique ID.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).[br]
## - [param row_id] [String]: Row ID.[br]
## - [param transaction_id] [String]: Transaction ID for staging the operation.[br]
##[br]
## Returns:[br]
## - [Variant] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func delete_row(database_id: String, table_id: String, row_id: String, transaction_id: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())
    _path = _path.replace('{rowId}', row_id.uri_encode())

    var _params := {}
    if transaction_id != null:
        _params['transactionId'] = transaction_id

    var _headers := {
        'content-type': 'application/json',
    }

    var model_script = null


    return await _call('delete', _path, _headers, _params, model_script)


## Decrement a specific column of a row by a given value.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID.[br]
## - [param row_id] [String]: Row ID.[br]
## - [param column] [String]: Column key.[br]
## - [param value] [float]: Value to increment the column by. The value must be a number.[br]
## - [param min] [float]: Minimum value for the column. If the current value is lesser than this value, an exception will be thrown.[br]
## - [param transaction_id] [String]: Transaction ID for staging the operation.[br]
##[br]
## Returns:[br]
## - [AppwriteRow] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func decrement_row_column(database_id: String, table_id: String, row_id: String, column: String, value: Variant = null, min: Variant = null, transaction_id: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if value != null and not value is float and not typeof(value) == TYPE_INT:
        return AppwriteException.new("Invalid type for parameter 'value'. Expected float.", 0, "argument_error", "")
    if min != null and not min is float and not typeof(min) == TYPE_INT:
        return AppwriteException.new("Invalid type for parameter 'min'. Expected float.", 0, "argument_error", "")
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/decrement'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())
    _path = _path.replace('{rowId}', row_id.uri_encode())
    _path = _path.replace('{column}', column.uri_encode())

    var _params := {}
    if value != null:
        _params['value'] = value
    if min != null:
        _params['min'] = min
    if transaction_id != null:
        _params['transactionId'] = transaction_id

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteRow


    return await _call('patch', _path, _headers, _params, model_script)


## Increment a specific column of a row by a given value.[br]
##[br]
## Parameters:[br]
## - [param database_id] [String]: Database ID.[br]
## - [param table_id] [String]: Table ID.[br]
## - [param row_id] [String]: Row ID.[br]
## - [param column] [String]: Column key.[br]
## - [param value] [float]: Value to increment the column by. The value must be a number.[br]
## - [param max] [float]: Maximum value for the column. If the current value is greater than this value, an error will be thrown.[br]
## - [param transaction_id] [String]: Transaction ID for staging the operation.[br]
##[br]
## Returns:[br]
## - [AppwriteRow] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func increment_row_column(database_id: String, table_id: String, row_id: String, column: String, value: Variant = null, max: Variant = null, transaction_id: Variant = null) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional
    if value != null and not value is float and not typeof(value) == TYPE_INT:
        return AppwriteException.new("Invalid type for parameter 'value'. Expected float.", 0, "argument_error", "")
    if max != null and not max is float and not typeof(max) == TYPE_INT:
        return AppwriteException.new("Invalid type for parameter 'max'. Expected float.", 0, "argument_error", "")
    if transaction_id != null and not transaction_id is String:
        return AppwriteException.new("Invalid type for parameter 'transaction_id'. Expected String.", 0, "argument_error", "")

    var _path := '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/increment'
    _path = _path.replace('{databaseId}', database_id.uri_encode())
    _path = _path.replace('{tableId}', table_id.uri_encode())
    _path = _path.replace('{rowId}', row_id.uri_encode())
    _path = _path.replace('{column}', column.uri_encode())

    var _params := {}
    if value != null:
        _params['value'] = value
    if max != null:
        _params['max'] = max
    if transaction_id != null:
        _params['transactionId'] = transaction_id

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteRow


    return await _call('patch', _path, _headers, _params, model_script)


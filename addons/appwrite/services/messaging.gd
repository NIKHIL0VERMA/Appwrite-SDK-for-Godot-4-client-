extends "../utils/service.gd"
## The Messaging service allows you to send messages to any provider type (SMTP, push notification, SMS, etc.).


## Create a new subscriber.[br]
##[br]
## Parameters:[br]
## - [param topic_id] [String]: Topic ID. The topic ID to subscribe to.[br]
## - [param subscriber_id] [String]: Subscriber ID. Choose a custom Subscriber ID or a new Subscriber ID.[br]
## - [param target_id] [String]: Target ID. The target ID to link to the specified Topic ID.[br]
##[br]
## Returns:[br]
## - [AppwriteSubscriber] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func create_subscriber(topic_id: String, subscriber_id: String, target_id: String) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional

    var _path := '/messaging/topics/{topicId}/subscribers'
    _path = _path.replace('{topicId}', topic_id.uri_encode())

    var _params := {}
    _params['subscriberId'] = subscriber_id
    _params['targetId'] = target_id

    var _headers := {
        'content-type': 'application/json',
        'accept': 'application/json',
    }

    var model_script = AppwriteSubscriber


    return await _call('post', _path, _headers, _params, model_script)


## Delete a subscriber by its unique ID.[br]
##[br]
## Parameters:[br]
## - [param topic_id] [String]: Topic ID. The topic ID subscribed to.[br]
## - [param subscriber_id] [String]: Subscriber ID.[br]
##[br]
## Returns:[br]
## - [Variant] on success.[br]
##[br]
## Errors:[br]
## - Returns error data as [member AppwriteException].
func delete_subscriber(topic_id: String, subscriber_id: String) -> Variant :
    # Runtime type checking, GDScript typed vars don't support null or optional

    var _path := '/messaging/topics/{topicId}/subscribers/{subscriberId}'
    _path = _path.replace('{topicId}', topic_id.uri_encode())
    _path = _path.replace('{subscriberId}', subscriber_id.uri_encode())

    var _params := {}

    var _headers := {
        'content-type': 'application/json',
    }

    var model_script = null


    return await _call('delete', _path, _headers, _params, model_script)


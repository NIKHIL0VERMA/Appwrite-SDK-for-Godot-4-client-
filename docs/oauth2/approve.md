## approve
Approve an OAuth2 grant after the user gives consent. Returns the `redirectUrl` the end user should be sent to. The consent screen may optionally pass enriched `authorization_details` to record the concrete resources the user selected. You can pass Accept header of `application/json` to receive a JSON response instead of a redirect.

---

### Usage Example

```gdscript
extends Node

func _ready():
    # You can skip setup if you have .env
    Appwrite.set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    Appwrite.set_project('<YOUR_PROJECT_ID>') # Your project ID

    var result = await Appwrite.oauth2.approve(
        '<GRANT_ID>',
        '<AUTHORIZATION_DETAILS>' # optional
    )

    if result is AppwriteException:
        push_error(result.message)
    
    if result is AppwriteOauth2Approve:
        print(result.to_dict())
```
---
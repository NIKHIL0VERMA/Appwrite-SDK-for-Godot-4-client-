## get
Get a presence log by its unique ID. Entries whose `expiresAt` is in the past are treated as not found.


---

### Usage Example

```gdscript
extends Node

func _ready():
    # You can skip setup if you have .env
    Appwrite.set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    Appwrite.set_project('<YOUR_PROJECT_ID>') # Your project ID

    var result = await Appwrite.presences.xget(
        '<PRESENCE_ID>'
    )

    if result is AppwriteException:
        push_error(result.message)
    
    if result is AppwritePresence:
        print(result.to_dict())
```
---
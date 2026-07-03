## update
Update a presence log by its unique ID. Using the patch method you can pass only specific fields that will get updated.


---

### Usage Example

```gdscript
extends Node

func _ready():
    # You can skip setup if you have .env
    Appwrite.set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    Appwrite.set_project('<YOUR_PROJECT_ID>') # Your project ID

    var result = await Appwrite.presences.update(
        '<PRESENCE_ID>',
        '<STATUS>', # optional
        '2020-10-15T06:38:00.000+00:00', # optional
        {}, # optional
        ["read("any")"], # optional
        false # optional
    )

    if result is AppwriteException:
        push_error(result.message)
    
    if result is AppwritePresence:
        print(result.to_dict())
```
---
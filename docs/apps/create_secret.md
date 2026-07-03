## createSecret
Create a new client secret for an application.

---

### Usage Example

```gdscript
extends Node

func _ready():
    # You can skip setup if you have .env
    Appwrite.set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    Appwrite.set_project('<YOUR_PROJECT_ID>') # Your project ID

    var result = await Appwrite.apps.create_secret(
        '<APP_ID>'
    )

    if result is AppwriteException:
        push_error(result.message)
    
    if result is AppwriteAppSecretPlaintext:
        print(result.to_dict())
```
---
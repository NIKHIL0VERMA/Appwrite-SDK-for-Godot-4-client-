## getPrefs
Get the preferences as a key-value object for the currently logged in user.

---

### Usage Example

```gdscript
extends Node

func _ready():
    # You can skip setup if you have .env
    Appwrite.set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    Appwrite.set_project('<YOUR_PROJECT_ID>') # Your project ID

    var result = await Appwrite.account.get_prefs(
    )

    if result is AppwriteException:
        push_error(result.message)
    
    if result is AppwritePreferences:
        print(result.to_dict())
```
---
## updateTeam
Transfer an application to another team by its unique ID.

---

### Usage Example

```gdscript
extends Node

func _ready():
    # You can skip setup if you have .env
    Appwrite.set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    Appwrite.set_project('<YOUR_PROJECT_ID>') # Your project ID

    var result = await Appwrite.apps.update_team(
        '<APP_ID>',
        '<TEAM_ID>'
    )

    if result is AppwriteException:
        push_error(result.message)
    
    if result is AppwriteApp:
        print(result.to_dict())
```
---
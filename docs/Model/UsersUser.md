# # UsersUser

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** | The content object id of the account. |
**login** | **string** |  |
**email** | **string** | Only for a requester who may assign roles (role/assign); null otherwise. |
**name** | **string** |  |
**states** | **string[]** | The most pressing first; active when none applies. |
**enabled** | **bool** |  |
**unactivated** | **bool** | Disabled and still waiting for its activation. |
**locked** | **bool** | More failed sign-ins than [UserSettings] MaxNumberOfFailedLogin allows. |
**failed_login_attempts** | **int** |  |
**login_count** | **int** |  |
**last_login** | **\DateTime** | The last sign-in or the last request after a longer pause; null: never. |
**idle_days** | **int** | Whole days since lastLogin; null: never. |
**object** | **string** | The state of the account&#39;s content object. |
**main_node_id** | **int** |  |
**groups** | [**\Exponential\Client\Model\UsersGroupRef[]**](UsersGroupRef.md) | The parents of its locations. |
**roles** | **string[]** | The names of the roles assigned to it or to a group above it. |
**shared_login** | **int** | How many listed accounts have this login, in any case (1: only this one). |
**shared_email** | **int** | How many listed accounts have this address (1: only this one); null without role/assign. |
**max_login** | **int** | Simultaneous sign-ins allowed; null: no limit. |
**created** | **\DateTime** |  |
**modified** | **\DateTime** |  |
**role_assignments** | [**\Exponential\Client\Model\UsersRoleAssignment[]**](UsersRoleAssignment.md) |  |
**fields** | [**\Exponential\Client\Model\UsersField[]**](UsersField.md) |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)

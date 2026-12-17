# # MigrationStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pending** | **int** | Migrations that wait to be applied. |
**failed** | **int** |  |
**orphans** | **int** | Records whose migration file is gone. |
**total** | **int** |  |
**ready** | **bool** | The tables of the migrations exist. |
**environment** | **string** |  |
**engine** | **string** | The database engine: mysql, postgresql, sqlite, oracle, mongodb. |
**lock** | **string** | Who holds the lock of the installation (empty: nobody). |
**warnings** | **string[]** |  |
**errors** | **string[]** |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)

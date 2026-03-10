### It's possible to map serializable models to tables in your database. To do this, add the table key to your yaml file:
class: Company
table: company
fields:
  name: String


### Non persistent fields, You can opt out of creating a column in the database for a specific field by using the !persist keyword.
class: Company
table: company
fields:
  name: String, !persist 

### Data representation, Storing a field with a primitive / core dart type will be handled as its respective type. However, if you use a complex type, such as another model, a List, or a Map, these will be stored as a json object in the database.
class: Company
table: company
fields:
  address: Address # Stored as a json column

# This creates a database relation between two tables and always keeps the data in sync.
class: Company
table: company
fields:
  address: Address?, relation


### Change ID type
Changing the type of the id field allows you to customize the identifier type for your database tables. This is done by declaring the id field on table models with one of the supported types. If the field is omitted, the id field will still be created with type int, as have always been.
Type	Default	Default Persist options	Default Model options	Description
int	serial	serial (optional)	-	64-bit serial integer.
UuidValue	random	random	random	UUID v4 value.

# Declaring a Custom ID Type
class: UuidIdTable
table: uuid_id_table
fields:
  id: UuidValue?, defaultPersist=random
















































































































































































































































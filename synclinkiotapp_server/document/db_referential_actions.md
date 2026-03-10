### Available referential actions
Action	Description
NoAction	If any constraint violation occurs, no action will be taken, and an error will be raised.
Restrict	If any referencing rows still exist when the constraint is checked, an error is raised.
SetDefault	The field will revert to its default value. Note: This action necessitates that a default value is configured for the field.
Cascade	Any action taken on the parent (update/delete) will be mirrored in the child.
SetNull	The field value is set to null. This action is permissible only if the field has been marked as optional.

# Syntax
relation(onUpdate=<ACTION>, onDelete=<ACTION>)
# Default values
如果沒有指定引用操作，將應用預設行為。如果關係被定義為物件關係，則onUpdate和onDelete的預設行為是NoAction:
parent: Model?, relation(onUpdate=NoAction, onDelete=NoAction)
如果關係被定義為id關係，預設行為是onUpdate的NoAction和onDelete的Cascade:
parentId: int?, relation(parent=model_table, onUpdate=NoAction, onDelete=Cascade)

Example:
# example.yaml
class: Example
table: example
fields:
  parentId: int?, relation(parent=example, onUpdate=SetNull, onDelete=NoAction)

在給定的示例中，如果example父項被更新，parentId將設定為空。 如果父級被刪除，則不會對parentId採取任何行動。



























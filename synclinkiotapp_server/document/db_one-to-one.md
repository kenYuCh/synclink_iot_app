### Defining the Relationship(one to one)
最簡單的情況，我們只需要在其中一個模型上新增一個 id 欄位。
# address.yaml
class: Address
table: address
fields:
  street: String

# user.yaml
class: User
table: user
fields:
  addressId: int, relation(parent=address) // Foreign key field
indexes:
  user_address_unique_idx:
    fields: addressId
    unique: true


# --- 沒有 id 對象 ---
透過在 User 類別中直接指定 Address 類型，Serverpod 可以自動為您處理這種關係。
# address.yaml
class: Address
table: address
fields:
  street: String

# user.yaml
class: User
table: user
fields:
  address: Address?, relation // Object relation field
indexes:
  user_address_unique_idx:
    fields: addressId
    unique: true

# --- 可選關係 ---
引入可選關鍵字後，自動產生的 addressId 欄位變成可為空。這表示 addressId 可以包含指向相關位址表的外鍵，也可以設定為 null，表示沒有關聯的位址。
# user.yaml
class: User
table: user
fields:
  address: Address?, relation(optional)
indexes:
  user_address_unique_idx:
    fields: addressId
    unique: true

# --- Custom foreign key field name ---
在這個範例中，我們使用 `field` 參數定義了一個自訂外鍵欄位。此參數定義了用作外鍵字段的字段。在本例中，我們使用了 `customIdField` 而不是預設的自動產生名稱。
如果您希望自訂外鍵允許為空，只需將其類型定義為 `int?` 即可。請注意，`field` 關鍵字不能與 `optional` 關鍵字一起使用。請直接將欄位標記為允許為空。
# user.yaml
class: User
table: user
fields:
  customIdField: int
  address: Address?, relation(field=customIdField)
indexes:
  user_address_unique_idx:
    fields: customIdField
    unique: true

# --- 雙方定義的獨立關係 ---
# user.yaml
class: User
table: user
fields:
  friendsAddress: Address?, relation
indexes:
  user_address_unique_idx:
    fields: friendsAddressId
    unique: true

# address.yaml
class: Address
table: address
fields:
  street: String
  resident: User?, relation
indexes:
  address_user_unique_idx:
    fields: residentId
    unique: true

# --- 雙向關係 ---
如果希望雙方都能存取同一關係，則可以定義雙向關係。
# user.yaml
class: User
table: user
fields:
  addressId: int
  address: Address?, relation(name=user_address, field=addressId)
indexes:
  user_address_unique_idx:
    fields: addressId
    unique: true

# address.yaml
class: Address
table: address
fields:
  street: String
  user: User?, relation(name=user_address)












  

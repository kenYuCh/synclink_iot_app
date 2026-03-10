由於您沒有直接控制模組內的模型，因此建議建立一個所謂的「橋接」表/模型，將模組的模型連結到您自己的模型。 這可以以我們通常設定一對一關係的方式完成。
# user.yaml
class: User
table: user
fields:
  userInfo: module:auth:UserInfo?, relation
  age: int
indexes:
  user_info_id_unique_idx:
    fields: userInfoId
    unique: true

### 高階示例
與「橋」表的一對一關係可以看起來像這樣。
# user.yaml
class: User
table: user
fields:
  userInfo: module:auth:UserInfo?, relation
  age: int
  company: Company?, relation(name=company_employee)
indexes:
  user_info_id_unique_idx:
    fields: userInfoId
    unique: true
  company_unique_idx:
    fields: companyId
    unique: true

# company.yaml
class: Company
table: company
fields:
  name: String
  employees: List<User>?, relation(name=company_employee)



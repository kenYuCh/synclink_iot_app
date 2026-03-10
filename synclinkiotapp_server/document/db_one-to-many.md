### Defining the Relationship(one to many)
# --- Implicit definition, 透過隱式設置，Serverpod 根據表和類別結構確定並建立關係。
# company.yaml
class: Company
table: company
fields:
  name: String
  employees: List<Employee>?, relation

# employee.yaml
class: Employee
table: employee
fields:
  name: String

# --- Explicit definition, 在明確定義中，您可以直接指定一對多關係中的關係。

# company.yaml
class: Company
table: company
fields:
  name: String

# employee.yaml
class: Employee
table: employee
fields:
  name: String
  company: Company?, relation # Or through a foreign key field: companyId: int, relation


# --- 雙向關係 ---
# company.yaml
class: Company
table: company
fields:
  name: String
  employees: List<Employee>?, relation(name=company_employees) # or employees: List<Employee>?, relation(name=company_employees)

# employee.yaml
class: Employee
table: employee
fields:
  name: String
  company: Company?, relation(name=company_employees) # or companyId: int, relation(name=company_employees, parent=company)



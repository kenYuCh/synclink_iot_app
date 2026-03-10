### Self-relations
當一個表中存在一個外鍵，該外鍵引用了該表中自身的主鍵時，就會發生自引用或自關係。這會在同一張表中的不同行之間建立關係。

### 一對一
假設我們有一個博客，並且想要在文章之間創建鏈接，以便用戶可以在文章歷史記錄中向前和向後瀏覽。那我們可以建立一個自引用關係，指向鏈中的下一篇文章。
在這個例子中，存在一個命名關係，它保存著關係兩端的資料。字段 `nextId` 是一個可為空的字段，用於儲存下一篇文章的 ID。之所以允許為空，是因為如果已經建立了一篇文章，就無法建立第一筆記錄。下一篇文章代表「此側」的對象，而上一篇文章則代表「另一側」的對應對象。這意味著上一篇文章與其前一篇文章的 `nextId` 相關聯。
# post.yaml
class: Post
table: post
fields:
  content: String
  previous: Post?, relation(name=next_previous_post)
  nextId: int?
  next: Post?, relation(name=next_previous_post, field=nextId, onDelete=SetNull)
indexes:
  next_unique_idx:
    fields: nextId
    unique: true


### 一對多
在一對多自引用關係中，有一個物件欄位連線到列表欄位。 在這個例子中，我們模擬了貓和她潛在的小貓之間的關係。 每隻貓最多隻有一個母親，但可以有n只小貓，為了簡潔，我們只模仿了母親。欄位motherId: int? 被注入到dart類中，該欄位是空的，因為我們將fieldmother標記為optional關係。 我們現在可以透過檢視其他貓的motherId找到所有小貓，這些母貓應該與當前貓的id欄位相匹配。 另一隻貓可以透過檢視當前貓的motherId，並將其與另一隻貓id欄位進行匹配來找到。
# cat.yaml
class: Cat
table: cat
fields:
  name: String
  mother: Cat?, relation(name=cat_kittens, optional, onDelete=SetNull)
  kittens: List<Cat>?, relation(name=cat_kittens)


### 多對多
讓我們想象一下，我們有一個系統，我們有可以阻止其他成員的成員。 我們希望能夠詢問我遮蔽了誰，誰遮蔽了我。 這可以透過將資料建模為多對多關係來實現。
每個成員都有他們遮蔽的所有其他成員的列表，還有另一個遮蔽他們的所有成員的列表。 但由於列表側需要指向外來鍵，不能直接指向另一個列表，我們必須定義一個連線表來保持行之間的連線。
# member.yaml
class: Member
table: member
fields:
  name: String
  blocking: List<Blocking>?, relation(name=member_blocked_by_me)
  blockedBy: List<Blocking>?, relation(name=member_blocking_me)

# blocking.yaml
class: Blocking
table: blocking
fields:
  blocked: Member?, relation(name=member_blocking_me, onDelete=Cascade)
  blockedBy: Member?, relation(name=member_blocked_by_me, onDelete=Cascade)
indexes:
  blocking_blocked_unique_idx:
    fields: blockedId, blockedById
    unique: true

請注意，連線表中的blockedBy欄位與成員表中的blocking欄位相關聯。 我們還在blockedId和blockedById上添加了一個組合的唯一約束，這確保了我們每個關係只有一個條目，這意味著我只能阻止一次其他成員。
級聯刪除意味著，如果成員被刪除，該成員的所有阻止條目也會被刪除。























































































































































































































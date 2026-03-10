### Defining the Relationship(many to many)

# --- Many tables ---
課程表和學生表都與註冊表有直接關係，但彼此之間沒有直接關係。
請注意，對於多個表，名稱參數不同，分別是 course_enrollments 和 student_enrollments。這是因為連接表中的每一行都與 Course 表和 Student 表有關聯。
# course.yaml
class: Course
table: course
fields:
  name: String
  enrollments: List<Enrollment>?, relation(name=course_enrollments)

# student.yaml
class: Student
table: student
fields:
  name: String
  enrollments: List<Enrollment>?, relation(name=student_enrollments)

###  接線表
註冊表充當課程表和學生表之間的橋樑。它包含來自這兩個表的外鍵，表示多對多關係。
學生ID和課程ID組合的唯一索引確保每個學生只能選修同一門課程一次。如果省略此索引，則允許學生多次選修同一門課程。

# enrollment.yaml
class: Enrollment
table: enrollment
fields:
  student: Student?, relation(name=student_enrollments)
  course: Course?, relation(name=course_enrollments)
indexes:
  enrollment_index_idx:
    fields: studentId, courseId
    unique: true

































































































































































































































































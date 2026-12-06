// تعريف نوع المادة (PDF, Image, Video, Link, Other)
enum MaterialType { pdf, image, video, link, other }

// نموذج المادة (الملف)
class MaterialItem {
  final String id;
  final String title;
  final MaterialType type;
  final DateTime uploadDate;
  final String uploadedBy;
  final String url; // رابط الملف الفعلي (للمعاينة/التنزيل)

  MaterialItem({
    required this.id,
    required this.title,
    required this.type,
    required this.uploadDate,
    required this.uploadedBy,
    required this.url,
  });
}

// نموذج الفولدر (المجلد)
class Folder {
  final String id;
  final String title;
  final List<MaterialItem> materials; // الملفات داخل هذا الفولدر

  Folder({required this.id, required this.title, required this.materials});
}

// نموذج الكورس (المادة الدراسية)
class Course {
  final String id;
  final String name;
  final int semester;

  Course({required this.id, required this.name, required this.semester});
}

// --- البيانات الوهمية (Mock Data) ---

// بيانات الكورسات مقسمة حسب الفصول الدراسية
final Map<int, List<Course>> mockSemestersData = {
  1: [
    Course(id: '1', name: 'Introduction to Programming', semester: 1),
    Course(id: '2', name: 'Calculus I', semester: 1),
    Course(id: '3', name: 'Physics I', semester: 1),
    Course(id: '4', name: 'Digital Logic Design', semester: 1),
    Course(id: '5', name: 'Technical Writing', semester: 1),
    Course(id: '6', name: 'English Language I', semester: 1),
  ],
  2: [
    Course(id: '7', name: 'Data Structures & Algorithms', semester: 2),
    Course(id: '8', name: 'Web Development', semester: 2),
    Course(id: '9', name: 'Database Systems', semester: 2),
    Course(id: '10', name: 'Computer Networks', semester: 2),
    Course(id: '11', name: 'Operating Systems', semester: 2),
    Course(id: '12', name: 'Software Engineering', semester: 2),
  ],
  3: [
    Course(id: '13', name: 'Object-Oriented Programming', semester: 3),
    Course(id: '14', name: 'Computer Architecture', semester: 3),
    Course(id: '15', name: 'Discrete Mathematics', semester: 3),
    Course(id: '16', name: 'Linear Algebra', semester: 3),
    Course(id: '17', name: 'Probability & Statistics', semester: 3),
    Course(id: '18', name: 'Digital Electronics', semester: 3),
  ],
  4: [
    Course(id: '19', name: 'Artificial Intelligence', semester: 4),
    Course(id: '20', name: 'Machine Learning', semester: 4),
    Course(id: '21', name: 'Computer Graphics', semester: 4),
    Course(id: '22', name: 'Mobile Development', semester: 4),
    Course(id: '23', name: 'Information Security', semester: 4),
    Course(id: '24', name: 'Cloud Computing', semester: 4),
  ],
  5: [
    Course(id: '25', name: 'Advanced Algorithms', semester: 5),
    Course(id: '26', name: 'Compiler Design', semester: 5),
    Course(id: '27', name: 'Distributed Systems', semester: 5),
    Course(id: '28', name: 'Human-Computer Interaction', semester: 5),
    Course(id: '29', name: 'Image Processing', semester: 5),
    Course(id: '30', name: 'Network Security', semester: 5),
  ],
  6: [
    Course(id: '31', name: 'Big Data Analytics', semester: 6),
    Course(id: '32', name: 'Internet of Things', semester: 6),
    Course(id: '33', name: 'Blockchain Technology', semester: 6),
    Course(id: '34', name: 'Natural Language Processing', semester: 6),
    Course(id: '35', name: 'Computer Vision', semester: 6),
    Course(id: '36', name: 'DevOps', semester: 6),
  ],
  7: [
    Course(id: '37', name: 'Software Testing', semester: 7),
    Course(id: '38', name: 'Project Management', semester: 7),
    Course(id: '39', name: 'Parallel Computing', semester: 7),
    Course(id: '40', name: 'Quantum Computing', semester: 7),
    Course(id: '41', name: 'Game Development', semester: 7),
    Course(id: '42', name: 'Augmented Reality', semester: 7),
  ],
  8: [
    Course(id: '43', name: 'Graduation Project I', semester: 8),
    Course(id: '44', name: 'Advanced Topics in AI', semester: 8),
    Course(id: '45', name: 'Entrepreneurship', semester: 8),
    Course(id: '46', name: 'Research Methodology', semester: 8),
    Course(id: '47', name: 'Ethics in Computing', semester: 8),
    Course(id: '48', name: 'Internship', semester: 8),
  ],
};

// بيانات الفولدرات الوهمية (هذا يحتاج لربطه بالـ courseTitle)
// هذه الدالة تعطي فولدرات افتراضية. في تطبيق حقيقي، ستكون هناك بيانات من الـ backend
// التي تعطي الفولدرات بناءً على courseTitle.
List<Folder> getMockFoldersForCourse(String courseTitle) {
  // يمكننا هنا "محاكاة" بيانات مختلفة لكل كورس
  switch (courseTitle) {
    case 'Introduction to Programming':
      return [
        Folder(
          id: 'f1_ip',
          title: 'Intro Lecture Notes',
          materials: [
            MaterialItem(
              id: 'm1_ip',
              title: 'Variables and Data Types.pdf',
              type: MaterialType.pdf,
              uploadDate: DateTime(2023, 10, 26),
              uploadedBy: 'Dr. Ahmed Mahmoud',
              url: 'https://example.com/ip/variables.pdf',
            ),
            MaterialItem(
              id: 'm2_ip',
              title: 'First Program Demo.mp4',
              type: MaterialType.video,
              uploadDate: DateTime(2023, 10, 25),
              uploadedBy: 'TA. Sarah Kamal',
              url: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
            ),
          ],
        ),
        Folder(
          id: 'f2_ip',
          title: 'Assignments & Solutions',
          materials: [
            MaterialItem(
              id: 'm3_ip',
              title: 'Assignment 1.pdf',
              type: MaterialType.pdf,
              uploadDate: DateTime(2023, 11, 2),
              uploadedBy: 'Dr. Ahmed Mahmoud',
              url: 'https://example.com/ip/assignment1.pdf',
            ),
          ],
        ),
      ];
    case 'Calculus I':
      return [
        Folder(
          id: 'f1_calc',
          title: 'Limits and Continuity',
          materials: [
            MaterialItem(
              id: 'm1_calc',
              title: 'Chapter 1 Limits.pdf',
              type: MaterialType.pdf,
              uploadDate: DateTime(2023, 9, 10),
              uploadedBy: 'Dr. Fatima Ali',
              url: 'https://example.com/calc/limits.pdf',
            ),
          ],
        ),
        Folder(
          id: 'f2_calc',
          title: 'Derivatives',
          materials: [
            MaterialItem(
              id: 'm2_calc',
              title: 'Derivative Rules.jpg',
              type: MaterialType.image,
              uploadDate: DateTime(2023, 9, 15),
              uploadedBy: 'TA. Omar Khaled',
              url: 'https://picsum.photos/600/400?random=2',
            ),
          ],
        ),
      ];
    // يمكنك إضافة المزيد من حالات الـ switch لكل كورس لتقديم فولدرات مختلفة
    default:
      // فولدرات افتراضية لأي كورس لا يوجد له بيانات محددة
      return [
        Folder(
          id: 'f_default_1',
          title: 'General Lectures',
          materials: [
            MaterialItem(
              id: 'm_def_1',
              title: 'Course Overview.pdf',
              type: MaterialType.pdf,
              uploadDate: DateTime(2023, 9, 1),
              uploadedBy: 'Course Coordinator',
              url: 'https://example.com/default/overview.pdf',
            ),
          ],
        ),
        Folder(
          id: 'f_default_2',
          title: 'Exams & Quizzes',
          materials: [
            MaterialItem(
              id: 'm_def_2',
              title: 'Midterm Exam 2023.pdf',
              type: MaterialType.pdf,
              uploadDate: DateTime(2023, 11, 15),
              uploadedBy: 'Department',
              url: 'https://example.com/default/midterm.pdf',
            ),
          ],
        ),
      ];
  }
}

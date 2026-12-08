import 'package:flutter/material.dart';
import 'package:lms_design/model/course_model.dart';

class SampleCoursesData {
  SampleCoursesData._();

  static const List<String> publicCategories = [
    'All courses',
    'Language & communication',
    'Technology & development',
    'Professional skills',
    'Thinking & strategy',
  ];

  static String categoryPillLabel(String category) {
    switch (category) {
      case 'Language & communication':
        return 'Languages';
      case 'Technology & development':
        return 'Technology';
      case 'Professional skills':
        return 'Skills';
      case 'Thinking & strategy':
        return 'Thinking';
      default:
        return category;
    }
  }

  static const List<CourseModel> allCourses = [
    CourseModel(
      id: 'ielts',
      name: 'IELTS',
      category: 'Language & communication',
      trainer: 'Ayesha Ahmed',
      trainerInitials: 'AA',
      duration: '1 month',
      batch: 'Batch 4',
      time: 'Online · Any time',
      roll: 'Demo-26-0042',
      nextLesson: 'Speaking · Part 2: Your story',
      description: 'Develop your reading, listening, writing and speaking through guided practice and clear learning goals.',
      totalLessons: 25,
      completedLessons: 18,
      enrolled: true,
      coverIcon: Icons.record_voice_over_rounded,
      modules: [
        CourseModule(
          id: 'ielts-reading',
          title: 'Reading',
          lessons: [
            'Finding the main idea',
            'Scanning for specific information',
            'Skimming a passage',
            'Understanding context',
            'Connecting ideas',
            'Recognising a writer’s purpose',
            'Making inferences',
            'Timed reading practice',
            'Reading review',
          ],
        ),
        CourseModule(
          id: 'ielts-listening',
          title: 'Listening',
          lessons: [
            'Listening for key details',
            'Understanding speaker intent',
            'Listening practice & review',
          ],
        ),
        CourseModule(
          id: 'ielts-writing',
          title: 'Writing',
          lessons: [
            'Planning a clear response',
            'Building coherent paragraphs',
            'Writing review & feedback',
          ],
        ),
      ],
    ),
    CourseModel(
      id: 'web',
      name: 'Web Development',
      category: 'Technology & development',
      trainer: 'Ahmed Raza',
      trainerInitials: 'AR',
      duration: '8 months',
      batch: 'Batch 1',
      time: '06:00 PM – 08:00 PM',
      roll: 'D0124',
      nextLesson: 'Responsive layouts with CSS Grid',
      description: 'Build practical web skills through structured lessons, coding exercises and project-based assignments.',
      totalLessons: 25,
      completedLessons: 12,
      enrolled: true,
      coverIcon: Icons.code_rounded,
      modules: [
        CourseModule(
          id: 'web-programming',
          title: 'Programming',
          lessons: [
            'Getting started with web development',
            'Building responsive layouts',
            'JavaScript fundamentals',
          ],
        ),
        CourseModule(
          id: 'web-database',
          title: 'Database',
          lessons: [
            'Understanding relational data',
            'Writing your first query',
          ],
        ),
      ],
    ),
    CourseModel(
      id: 'elementary',
      name: 'Elementary Level 50 & 60 WPM',
      category: 'Professional skills',
      trainer: 'Learning team',
      trainerInitials: 'LT',
      duration: 'Ask admissions',
      batch: 'Batch 1',
      time: '10:30 AM – 12:30 PM',
      roll: '01279',
      nextLesson: 'Accuracy before speed',
      description: 'Build accuracy and confidence with guided elementary-level speed practice.',
      totalLessons: 25,
      completedLessons: 21,
      enrolled: true,
      coverIcon: Icons.keyboard_alt_rounded,
      modules: [
        CourseModule(
          id: 'elem-accuracy',
          title: 'Accuracy & technique',
          lessons: ['Setting up for practice', 'Building accurate habits'],
        ),
        CourseModule(
          id: 'elem-50',
          title: '50 WPM practice',
          lessons: ['Guided 50 WPM practice', 'Accuracy review'],
        ),
        CourseModule(
          id: 'elem-60',
          title: '60 WPM practice',
          lessons: ['Building your rhythm', 'Speed & accuracy checkpoint'],
        ),
      ],
    ),
    CourseModel(
      id: 'secondary',
      name: 'Secondary Level 70 & 80 WPM',
      category: 'Professional skills',
      trainer: 'Learning team',
      trainerInitials: 'LT',
      duration: 'Ask admissions',
      batch: 'Batch 1',
      time: '10:00 AM – 12:00 PM',
      roll: '012645',
      nextLesson: 'Setting your practice baseline',
      description: 'Progress to higher-speed practice while keeping accuracy and consistency in focus.',
      totalLessons: 25,
      completedLessons: 0,
      enrolled: true,
      coverIcon: Icons.speed_rounded,
      modules: [
        CourseModule(
          id: 'sec-70',
          title: '70 WPM practice',
          lessons: ['Finding a consistent pace', 'Guided 70 WPM practice'],
        ),
        CourseModule(
          id: 'sec-80',
          title: '80 WPM practice',
          lessons: ['Building speed', 'Guided 80 WPM practice'],
        ),
        CourseModule(
          id: 'sec-review',
          title: 'Accuracy review',
          lessons: ['Reviewing your progress', 'Final practice reflection'],
        ),
      ],
    ),
    CourseModel(
      id: 'problem-solving',
      name: 'Advanced Problem Solving',
      category: 'Thinking & strategy',
      trainer: 'Learning team',
      trainerInitials: 'LT',
      duration: 'Ask admissions',
      batch: 'Not assigned',
      time: 'Schedule coming soon',
      roll: 'PTMS-26-02',
      nextLesson: 'Thinking in frameworks',
      description: 'Explore structured approaches to complex problems, test assumptions and turn ideas into practical solutions.',
      totalLessons: 25,
      completedLessons: 17,
      enrolled: true,
      coverIcon: Icons.psychology_rounded,
      modules: [
        CourseModule(
          id: 'ps-framing',
          title: 'Problem framing',
          lessons: ['Understanding the problem', 'Breaking a problem down'],
        ),
        CourseModule(
          id: 'ps-critical',
          title: 'Critical thinking',
          lessons: ['Testing assumptions', 'Evaluating evidence'],
        ),
        CourseModule(
          id: 'ps-practical',
          title: 'Practical application',
          lessons: ['Comparing possible solutions', 'Practical challenge'],
        ),
      ],
    ),
    CourseModel(
      id: 'pte',
      name: 'PTE',
      category: 'Language & communication',
      trainer: 'Ayesha Ahmed',
      trainerInitials: 'AA',
      duration: '8 weeks',
      batch: 'Choose during enrollment',
      time: 'See available batches',
      description: 'Explore guided preparation for the Pearson Test of English, with practice across reading, listening and writing.',
      totalLessons: 12,
      completedLessons: 0,
      enrolled: false,
      coverIcon: Icons.translate_rounded,
      modules: [
        CourseModule(
          id: 'pte-reading',
          title: 'Reading',
          lessons: ['PTE reading introduction', 'Reading practice'],
        ),
        CourseModule(
          id: 'pte-listening',
          title: 'Listening',
          lessons: ['PTE listening introduction', 'Listening practice'],
        ),
        CourseModule(
          id: 'pte-writing',
          title: 'Writing',
          lessons: ['Planning your response', 'Writing practice'],
        ),
      ],
    ),
  ];

  static List<CourseModel> get enrolledCourses =>
      allCourses.where((c) => c.enrolled).toList(growable: false);

  static const List<NoticeItem> notices = [
    NoticeItem(
      type: 'ASSESSMENT TEST',
      title: 'Listening assessment is coming up',
      subtitle: 'IELTS · Friday, 13 November · 10:00 AM',
      icon: Icons.quiz_outlined,
      tone: NoticeTone.warning,
    ),
    NoticeItem(
      type: 'FEE REMINDER',
      title: 'Your next instalment is due',
      subtitle: 'Web Development · Rs. 5,000 · Due 03 December',
      icon: Icons.account_balance_wallet_outlined,
      tone: NoticeTone.accent,
    ),
    NoticeItem(
      type: 'CLASS SCHEDULE',
      title: 'Your speaking practice is today',
      subtitle: 'IELTS · 04:00 PM · Online classroom',
      icon: Icons.calendar_today_outlined,
      tone: NoticeTone.info,
    ),
  ];
}

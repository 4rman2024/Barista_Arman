class Experience {
  final String role, company, period, location;
  final List<String> points;
  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.location,
    required this.points,
  });
}

class BaristaBio {
  final String name, title, location, about;
  final int yearsExperience;
  final String photoAsset;
  final String? videoUrl;
  final List<String> specialties;
  final List<Experience> experience;
  final String? email, phone;
  final List<String> languages;

  const BaristaBio({
    required this.name,
    required this.title,
    required this.location,
    required this.about,
    required this.yearsExperience,
    required this.photoAsset,
    required this.specialties,
    required this.experience,
    required this.languages,
    this.videoUrl,
    this.email,
    this.phone,
  });
}

const myBio = BaristaBio(
  name: 'Arman Sarwar',
  title: 'Head Barista',
  yearsExperience: 6,
  location: 'Fereej Abdel Aziz, Doha, Qatar',
  photoAsset: 'profile.png',
  videoUrl: '', // এখানে তোমার ভিডিওর লিংক দেবে
  about: 'Qualified Barista with 5+ years of experience in high-paced specialty coffee shops. Skilled in espresso calibration, milk texturing, latte art, pour-over, and cold brew. Experienced in POS, hygiene standards, and equipment maintenance.',
  specialties: [
    'Espresso Calibration',
    'Latte Art',
    'Pour-Over',
    'Cold Brew',
    'POS & Cashier',
    'Staff Training',
    'Inventory Management',
  ],
  languages: ['Bengali (Native)', 'English', 'Arabic', 'Hindi', 'Urdu'],
  experience: [
    Experience(
      role: 'Senior Barista',
      company: 'Blackout Specialty Coffee',
      period: 'Sep 2023 – Present',
      location: 'Doha, Qatar',
      points: [
        'Coordinate the bar during shifts, assigning stations and maintaining fast, consistent service.',
        'Dial in grinders and espresso machines daily; monitor shot extraction and milk consistency.',
        'Prepare specialty espresso drinks, pour-over, cold brew, and latte art.',
        'Train and mentor junior baristas on recipes, technique, and service standards.',
        'Manage inventory, orders, and restocking of coffee beans, milk, and materials.',
        'Manage opening/closing procedures, POS, and cash handling.',
      ],
    ),
    Experience(
      role: 'Barista',
      company: 'Cup and Go Coffee',
      period: 'Apr 2022 – Aug 2023',
      location: 'Doha, Qatar',
      points: [
        'High-volume specialty coffee preparation in a fast-paced takeaway environment.',
        'Constant espresso calibration and milk texturing to maintain quality.',
        'Speed and accuracy during peak hours.',
        'Accurate POS and cash management, hygiene, and equipment maintenance.',
      ],
    ),
    Experience(
      role: 'Barista',
      company: 'AT Cafe',
      period: '2021 – 2022',
      location: 'Lusail, Qatar',
      points: [
        'Managed daily bar activities, ensuring high-quality beverages and equipment maintenance.',
        'Consistent and professional customer service during every shift.',
      ],
    ),
    Experience(
      role: 'Owner / Store Operator',
      company: 'Mizan Store',
      period: '2018 – 2021',
      location: 'Bangladesh',
      points: [
        'Fast and efficient handling and preparation of customer orders.',
        'Cash management and daily store operations.',
        'Maintained store cleanliness and consistent service standards.',
      ],
    ),
    Experience(
      role: 'Barista',
      company: 'Kooz Alqahwah',
      period: '2018 – 2022',
      location: 'Saudi Arabia',
      points: [
        'Coffee preparation, customer greeting, order taking, and cashiering.',
        'Used espresso machines and managed stock replenishment.',
        'Maintained cleanliness, hygiene, and a welcoming environment.',
      ],
    ),
  ],
  email: 'armansarwar2024@gmail.com',
  phone: '+974 7404 4370',
);

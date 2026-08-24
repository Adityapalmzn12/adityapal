class PortfolioData {
  static const String name = 'ADITYA PAL';
  static const String role = 'Senior Flutter & Mobile Developer';
  static const String roleSecondary = 'Lead AI & Full-Stack Engineer';
  static const String subtitle = 'Flutter • Agentic AI • Real-Time Systems';
  static const String location = 'Noida, India';
  static const String description =
      'Mobile & Full-Stack Engineer with 7+ years of experience specializing in high-scale consumer applications, '
      'real-time architectures, and Agentic AI systems. Proven track record of shipping apps with 1M+ downloads '
      'and engineering production-grade AI-SDLC automation platforms with Human-in-the-Loop safety guardrails.';

  static const String email = 'adityapalmzn12@gmail.com';
  static const String phone = '+91 7834822293';
  static const String github = 'https://github.com/Adityapalmzn12';
  static const String linkedin = 'https://www.linkedin.com/in/aditya-pal-592a96125/';
  static const String resumeUrl = 'https://drive.google.com/file/d/1MOK2t-I3E5WlLRqk58oyg4eGFkufkcn5/view?usp=sharing';

  static const List<Map<String, dynamic>> metrics = [
    {'value': '7+', 'label': 'Years Experience'},
    {'value': '1M+', 'label': 'App Downloads'},
    {'value': '10K+', 'label': 'Concurrent Users'},
    {'value': '4.5+', 'label': 'App Rating'},
  ];

  static const List<Map<String, dynamic>> skills = [
    {'name': 'Flutter', 'category': 'Mobile', 'level': 0.95},
    {'name': 'Dart', 'category': 'Mobile', 'level': 0.95},
    {'name': 'Android (Kotlin/Java)', 'category': 'Mobile', 'level': 0.85},
    {'name': 'iOS', 'category': 'Mobile', 'level': 0.80},
    {'name': 'Flutter Web', 'category': 'Mobile', 'level': 0.85},
    {'name': 'LangGraph', 'category': 'Agentic AI', 'level': 0.90},
    {'name': 'OpenAI API', 'category': 'Agentic AI', 'level': 0.90},
    {'name': 'Claude API', 'category': 'Agentic AI', 'level': 0.85},
    {'name': 'Gemini API', 'category': 'Agentic AI', 'level': 0.85},
    {'name': 'Multi-Agent Systems', 'category': 'Agentic AI', 'level': 0.85},
    {'name': 'HITL Workflows', 'category': 'Agentic AI', 'level': 0.90},
    {'name': 'ReactJS', 'category': 'Frontend', 'level': 0.85},
    {'name': 'TypeScript', 'category': 'Frontend', 'level': 0.85},
    {'name': 'Redux', 'category': 'Frontend', 'level': 0.80},
    {'name': 'Node.js', 'category': 'Backend', 'level': 0.85},
    {'name': 'Express.js', 'category': 'Backend', 'level': 0.85},
    {'name': 'WebSockets', 'category': 'Backend', 'level': 0.85},
    {'name': 'GraphQL', 'category': 'Backend', 'level': 0.80},
    {'name': 'PostgreSQL', 'category': 'Database', 'level': 0.85},
    {'name': 'MongoDB', 'category': 'Database', 'level': 0.80},
    {'name': 'Redis', 'category': 'Database', 'level': 0.80},
    {'name': 'Firebase', 'category': 'Database', 'level': 0.90},
    {'name': 'Docker', 'category': 'DevOps', 'level': 0.80},
    {'name': 'CI/CD', 'category': 'DevOps', 'level': 0.85},
    {'name': 'AWS', 'category': 'DevOps', 'level': 0.75},
    {'name': 'GitHub Actions', 'category': 'DevOps', 'level': 0.85},
  ];

  static const List<Map<String, dynamic>> experience = [
    {
      'company': 'Yaama Tech',
      'location': 'Remote - Australia',
      'role': 'Senior Software Engineer',
      'period': 'Oct 2025 – Apr 2026',
      'year': 2025,
      'description': 'Architected & built enterprise AI-SDLC platform and real-time sports betting systems.',
      'highlights': [
        'Designed multi-agent AI-SDLC platform using LangGraph, Node.js, Flutter, and TypeScript, orchestrating 4 autonomous agents',
        'Implemented Human-in-the-Loop (HITL) approval state machines and deterministic execution guardrails',
        'Built high-throughput sports betting frontend/backend with Flutter, ReactJS, Node.js, and WebSockets',
        'Reduced UI rendering lag by 40% through widget tree optimization and BLoC state management',
        'Constructed 50+ reusable components to accelerate cross-team feature rollout',
      ],
      'tech': ['Flutter', 'LangGraph', 'Node.js', 'TypeScript', 'ReactJS', 'WebSockets', 'OpenAI'],
    },
    {
      'company': 'Shiprocket',
      'location': 'India',
      'role': 'Senior Software Engineer',
      'period': 'Nov 2022 – Oct 2025',
      'year': 2022,
      'description': 'Led mobile engineering for India\'s largest shipping aggregator.',
      'highlights': [
        'Led mobile engineering for flagship courier app with 1M+ Play Store downloads and 4.5+ star rating',
        'Developed ReactJS tracking dashboards automating logistics operations, cutting manual workflows by 35%',
        'Optimized app boot latency and startup time by 50% via multi-tier caching strategies',
        'Spearheaded automated release pipelines using Fastlane and Codemagic CI/CD',
        'Integrated operational customer support AI chatbot with OpenAI API and intent classification',
      ],
      'tech': ['Flutter', 'ReactJS', 'Node.js', 'Firebase', 'OpenAI', 'Fastlane', 'Codemagic'],
      'metrics': {
        'downloads': '1M+',
        'rating': '4.5+',
        'startupImprovement': '50%',
      },
    },
    {
      'company': 'Contract Engagements',
      'location': 'C-DAC, Kellton Tech, Publicis Sapient',
      'role': 'Mobile Developer',
      'period': 'Mar 2021 – Nov 2022',
      'year': 2021,
      'description': 'Built enterprise mobile solutions across healthcare, retail, and fintech domains.',
      'highlights': [
        'C-DAC: Built offline-first healthcare mobile app with SQLite background syncing for 500+ field workers',
        'Kellton Tech: Architected modular Flutter features with Provider, Hive offline storage, and resilient HTTP retry logic',
        'Publicis Sapient: Developed retail apps using Clean Architecture and BLoC, lowering RAM overhead by 30%',
        'Engineered automated deployment pipelines with GitHub Actions, Firebase Analytics, and Crashlytics',
      ],
      'tech': ['Flutter', 'Provider', 'BLoC', 'SQLite', 'Hive', 'Firebase', 'GitHub Actions'],
    },
    {
      'company': 'PlanetCast Media',
      'location': 'India',
      'role': 'Software Engineer',
      'period': 'Feb 2019 – Mar 2021',
      'year': 2019,
      'description': 'Developed cross-platform OTT streaming applications.',
      'highlights': [
        'Developed core features for cross-platform OTT streaming applications on Android and iOS',
        'Enhanced video playback pipelines, reducing buffering times by 25% through dynamic adaptive bit-rate tuning',
        'Configured automated build/release workflows using Jenkins and Firebase Cloud Messaging',
      ],
      'tech': ['Android', 'iOS', 'Flutter', 'Jenkins', 'Firebase'],
    },
  ];

  static const List<Map<String, dynamic>> projects = [
    {
      'title': 'AI-SDLC Platform',
      'subtitle': 'Enterprise Multi-Agent System',
      'description':
          'Enterprise-grade multi-agent autonomous engineering platform automating software development lifecycle phases. '
          'Orchestrates 4 specialized AI agents (Success Criteria, Planning, Execution, Validation) with Human-in-the-Loop controls.',
      'tech': ['Flutter', 'ReactJS', 'Node.js', 'TypeScript', 'LangGraph', 'OpenAI', 'Claude', 'Gemini', 'PostgreSQL', 'WebSockets', 'Docker'],
      'highlights': [
        'Success Criteria Agent for requirement definitions',
        'Planning Agent for task decomposition',
        'Execution Agent for code generation',
        'Validation Agent for test validation',
        'HITL controls at every critical checkpoint',
        'Deterministic state engine with context sharing',
      ],
      'category': 'AI',
      'featured': true,
      'links': {},
    },
    {
      'title': 'Palmerbet Live',
      'subtitle': '10K+ Concurrent Users',
      'description':
          'Real-time sports betting platform handling 10K+ concurrent users with live odds updates and instant bet placement.',
      'tech': ['Flutter', 'ReactJS', 'Node.js', 'WebSockets', 'Redis'],
      'highlights': [
        '10K+ concurrent users',
        'Real-time sports data',
        'Live odds updates',
        'Instant bet placement',
      ],
      'category': 'Mobile',
      'featured': true,
      'links': {
        'website': 'https://www.palmerbet.com',
      },
    },
    {
      'title': 'Shiprocket Courier App',
      'subtitle': '1M+ Downloads • 4.5+ Rating',
      'description':
          'Flagship logistics app with real-time shipment tracking, barcode scanning, and courier management. '
          'India\'s largest shipping aggregator mobile application.',
      'tech': ['Flutter', 'Firebase', 'Node.js', 'WebSockets'],
      'highlights': [
        '1M+ Play Store downloads',
        '4.5+ star rating',
        'Real-time shipment tracking',
        'Barcode scanning integration',
        '50% faster startup time',
      ],
      'category': 'Mobile',
      'featured': true,
      'links': {
        'playStore': 'https://play.google.com/store/apps/details?id=com.shiprocket.shiprocket',
        'appStore': 'https://apps.apple.com/in/app/shiprocket/id1493048283',
      },
    },
    {
      'title': 'Shiprocket Store',
      'subtitle': 'E-commerce Platform',
      'description':
          'E-commerce store builder platform for sellers to create online stores, manage products, inventory, orders, and payments.',
      'tech': ['ReactJS', 'Flutter', 'Node.js', 'PostgreSQL'],
      'highlights': [
        'Store builder for sellers',
        'Product & inventory management',
        'Order processing',
        'Payment integration',
      ],
      'category': 'Web',
      'featured': false,
      'links': {
        'website': 'https://appstore.shiprocket.in',
      },
    },
    {
      'title': 'Adani One Super-App',
      'subtitle': 'Loyalty & Payments Platform',
      'description':
          'Flutter super-app with payment integration, flight booking, and Adani Rewards loyalty program.',
      'tech': ['Flutter', 'Payment Gateway', 'Firebase'],
      'highlights': [
        'Payment integration',
        'Flight booking',
        'Loyalty rewards program',
      ],
      'category': 'Mobile',
      'featured': false,
      'links': {
        'playStore': 'https://play.google.com/store/apps/details?id=com.adani.oneapp',
        'appStore': 'https://apps.apple.com/in/app/adani-one/id1576124655',
      },
    },
    {
      'title': 'Railway HMIS',
      'subtitle': 'Healthcare Management System',
      'description':
          'Offline-first healthcare information management system for railway medical facilities using Flutter and SQLite.',
      'tech': ['Flutter', 'SQLite', 'Firebase'],
      'highlights': [
        'Offline-first architecture',
        'Background syncing',
        '500+ field workers supported',
      ],
      'category': 'Healthcare',
      'featured': false,
      'links': {
        'playStore': 'https://play.google.com/store/search?q=railway+hmis&c=apps',
      },
    },
    {
      'title': 'Pitra TV',
      'subtitle': 'OTT Streaming Platform',
      'description':
          'OTT streaming app with video playback, content catalog, and subscription management.',
      'tech': ['Flutter', 'Firebase', 'Video Player'],
      'highlights': [
        'Adaptive bitrate streaming',
        'Content catalog',
        'Subscription management',
      ],
      'category': 'Entertainment',
      'featured': false,
      'links': {
        'playStore': 'https://play.google.com/store/apps/details?id=com.pitratv',
      },
    },
  ];

  static const List<Map<String, dynamic>> aiAgents = [
    {
      'name': 'Success Criteria Agent',
      'description': 'Defines measurable success criteria and acceptance tests from requirements',
      'icon': '🎯',
      'color': 0xFF8B5CF6,
    },
    {
      'name': 'Planning Agent',
      'description': 'Decomposes tasks and creates execution roadmaps',
      'icon': '🗺️',
      'color': 0xFFEC4899,
    },
    {
      'name': 'Execution Agent',
      'description': 'Generates code and implements solutions',
      'icon': '⚡',
      'color': 0xFFF59E0B,
    },
    {
      'name': 'Validation Agent',
      'description': 'Reviews code quality and runs automated tests',
      'icon': '✅',
      'color': 0xFF10B981,
    },
    {
      'name': 'Human Gate',
      'description': 'Critical checkpoint for human approval, modification, or rejection',
      'icon': '👤',
      'color': 0xFF3B82F6,
    },
  ];

  static const List<Map<String, dynamic>> education = [
    {
      'institution': 'IIM Kozhikode',
      'degree': 'Executive MBA (EPGP)',
      'field': 'Management',
      'period': '',
    },
    {
      'institution': 'AKTU',
      'degree': 'B.Tech',
      'field': 'Computer Science & Engineering',
      'period': '',
    },
  ];
}

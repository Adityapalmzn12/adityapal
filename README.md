# Aditya Pal - Ultra-Animated Portfolio

A highly interactive, cinematic, animation-first portfolio website built with Flutter Web. This portfolio showcases engineering excellence through its own implementation - featuring premium interactions comparable to Lovable, Linear, and Vercel.

## Features

### Cinematic Experience
- **Loading Screen**: System initialization animation with checkmarks
- **Staggered Hero Animation**: Character-by-character name reveal, metrics count-up
- **Scroll-Driven Story**: Sections transition naturally as one continuous narrative

### Interactive Elements
- **Animated Network Background**: Hundreds of particles with connecting lines, data packets, and glowing nodes
- **Mouse Parallax**: 5 layers of depth responding to cursor movement
- **Magnetic Buttons**: Buttons pull toward cursor with hover effects
- **Custom Cursor**: Intelligent cursor that changes based on hover target

### Section Highlights

#### Hero Section
- Gradient text shaders
- Skill tags with staggered reveal
- Animated metrics counter
- Scroll indicator animation

#### Experience Timeline
- Interactive horizontal timeline
- Company nodes with pulse animation
- Expandable experience cards with tech stack

#### AI-SDLC Visualization (Main Highlight)
- Animated agent workflow diagram
- Data packets flowing between agents
- Human-in-the-Loop visualization
- Hover-responsive nodes with descriptions

#### Projects Showcase
- Featured project cards with background visualizations
- Expandable project details
- Tech stack badges
- Category-based coloring

#### Skills Section
- Category-organized skill chips
- Hover-reveal skill levels
- Pulse animations
- Progress bar indicators

#### Contact Section
- Glowing border animation
- Social link buttons with magnetic effect
- Animated headline gradient

### Performance Optimizations
- `RepaintBoundary` for isolated animations
- Efficient `CustomPainter` implementations
- Lazy section loading
- Throttled mouse movement
- Disposed animation controllers

### Accessibility
- Reduced motion support
- Proper semantic structure
- Keyboard navigation support
- High contrast text

## Tech Stack

- **Flutter Web** - Cross-platform UI framework
- **Custom Painters** - Network background, grid, particle system
- **Google Fonts** - Space Mono & Inter typography
- **Font Awesome** - Social icons
- **Visibility Detector** - Scroll-triggered animations

## Getting Started

### Prerequisites
- Flutter SDK (^3.9.0)
- Dart SDK (^3.9.0)

### Installation

```bash
# Clone the repository
git clone https://github.com/adityapal/portfolio.git

# Navigate to project
cd portfolio

# Get dependencies
flutter pub get

# Run in debug mode
flutter run -d chrome

# Build for production
flutter build web --release
```

### Deployment

The built web app is in `build/web/`. Deploy to any static hosting:

- **Firebase Hosting**: `firebase deploy`
- **Vercel**: Connect GitHub repo
- **Netlify**: Drag and drop `build/web/`
- **GitHub Pages**: Use GitHub Actions

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── portfolio_page.dart          # Main page orchestrator
├── core/
│   ├── theme.dart              # Colors, typography, responsive utils
│   ├── scroll_controller.dart  # Scroll state management
│   └── mouse_controller.dart   # Mouse position tracking
├── animations/
│   ├── animated_background.dart # Network particle system
│   └── text_animations.dart    # Character/word reveal
├── painters/
│   ├── network_painter.dart    # Particle network canvas
│   └── grid_painter.dart       # Background grid
├── widgets/
│   ├── magnetic_button.dart    # Magnetic interaction button
│   ├── custom_cursor.dart      # Intelligent cursor overlay
│   ├── animated_card.dart      # 3D tilt cards
│   ├── scroll_reveal.dart      # Scroll-triggered animations
│   ├── navigation.dart         # Nav bar and menu
│   ├── section_wrapper.dart    # Section layout wrapper
│   └── loading_screen.dart     # Initial loading animation
├── sections/
│   ├── hero_section.dart       # Landing hero
│   ├── about_section.dart      # About with architecture diagram
│   ├── experience_section.dart # Timeline and experience cards
│   ├── ai_sdlc_section.dart    # AI workflow visualization
│   ├── projects_section.dart   # Project showcase
│   ├── skills_section.dart     # Skills grid
│   └── contact_section.dart    # Contact and footer
└── data/
    └── portfolio_data.dart     # Content and configuration
```

## Customization

### Update Content
Edit `lib/data/portfolio_data.dart` to update:
- Personal information
- Experience entries
- Projects
- Skills
- Social links

### Theme Colors
Modify `lib/core/theme.dart` for:
- Color palette
- Typography scales
- Gradient definitions

### Animation Timing
Adjust durations in individual section files for:
- Stagger delays
- Transition durations
- Animation curves

## License

MIT License - Feel free to use this as a template for your own portfolio.

## Credits

Built by Aditya Pal as a demonstration of Flutter engineering excellence.

---

*"The animation quality should be one of the strongest demonstrations of engineering ability."*

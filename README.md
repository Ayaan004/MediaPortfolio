# Media Science Portfolio

A professional, modern portfolio website for Media Science graduates and digital creators. Built with HTML, CSS, and JavaScript featuring a bold dark theme with red accents.

## Features

✨ **Modern Design**
- Clean, professional dark theme
- Bold typography and smooth animations
- Fully responsive across all devices

🎨 **Sections Included**
- Hero section with professional introduction
- Project portfolio showcase
- Education & Skills display
- Work experience timeline
- Professional work process
- Contact form with social links

⚡ **Interactive Elements**
- Smooth scrolling navigation
- Scroll-triggered animations
- Hover effects and transitions
- Animated statistics counters
- Custom cursor effect
- Parallax background effects

## Quick Start

1. **Open the Portfolio**
   - Simply open `index.html` in your web browser
   - Or use a local development server for best results

2. **Using Live Server (Recommended)**
   ```bash
   # If you have VS Code with Live Server extension
   # Right-click on index.html and select "Open with Live Server"
   ```

## Customization Guide

### 1. Personal Information

**Edit `index.html`:**

- **Name & Title** (Line ~31-33):
  ```html
  <h1 class="hero-title">YOUR NAME HERE</h1>
  <p class="hero-subtitle">YOUR TITLE HERE</p>
  ```

- **Contact Information** (Lines ~380-410):
  - Update email address
  - Update phone number
  - Update location
  - Update website URL

### 2. Add Your Photo

Replace the profile placeholder:
1. Add your professional photo to the portfolio folder
2. In `index.html`, find the `.profile-placeholder` div (around line 46)
3. Replace it with:
   ```html
   <img src="your-photo.jpg" alt="Your Name" style="width: 100%; height: 100%; object-fit: cover;">
   ```

### 3. Update Projects

**In `index.html`, find the projects-grid section (around line 65):**

For each project:
- Update project number
- Change project title
- Modify category
- Edit description
- Update tags

**To add project images:**
```html
<div class="project-image">
    <img src="project1.jpg" alt="Project Name" style="width: 100%; height: 100%; object-fit: cover;">
</div>
```

### 4. Education Section

**Update your education details (around line 145):**
- University name
- Degree
- Dates
- Additional certifications

### 5. Skills

**Edit the skills list (around line 175):**
```html
<span class="skill-tag">YOUR SKILL</span>
```

Add or remove skills as needed.

### 6. Work Experience

**Update experience items (around line 220):**
- Company names
- Job titles
- Dates
- Responsibilities
- Skills gained

### 7. Color Scheme

**Edit `styles.css` (top of file):**
```css
:root {
    --primary-color: #dc143c;      /* Main red accent */
    --secondary-color: #8b0000;    /* Darker red */
    --dark-bg: #0a0a0a;           /* Main background */
    --darker-bg: #000000;         /* Darker sections */
    --light-text: #ffffff;        /* White text */
    --gray-text: #999999;         /* Gray text */
}
```

### 8. Statistics

**Update the stats (around line 56 in `index.html`):**
```html
<div class="stat-number">3+</div>
<div class="stat-label">YOUR LABEL</div>
```

### 9. Social Links

**Update social media links (around line 420):**
```html
<a href="https://linkedin.com/in/yourprofile" class="social-link">LinkedIn</a>
```

## Adding Images

### Project Images
1. Create an `images` folder in your portfolio directory
2. Add your project images there
3. Reference them in HTML:
   ```html
   <img src="images/project1.jpg" alt="Project Description">
   ```

### Best Practices
- Use high-quality images (at least 1920px wide for hero images)
- Optimize images for web (use tools like TinyPNG)
- Use JPG for photos, PNG for graphics with transparency
- Maintain consistent aspect ratios

## Form Functionality

The contact form currently shows an alert. To make it functional:

1. **Using FormSubmit (Free):**
   - Visit formsubmit.co
   - Update the form action in `index.html`:
   ```html
   <form action="https://formsubmit.co/your@email.com" method="POST">
   ```

2. **Using EmailJS (Recommended):**
   - Sign up at emailjs.com
   - Follow their integration guide
   - Update `script.js` with your EmailJS credentials

3. **Backend Integration:**
   - Connect to your own backend server
   - Use PHP, Node.js, or other server-side language

## Browser Support

✅ Chrome (latest)
✅ Firefox (latest)
✅ Safari (latest)
✅ Edge (latest)
✅ Mobile browsers

## Performance Tips

1. **Optimize Images:**
   - Compress all images before uploading
   - Use WebP format for better compression
   - Lazy load images below the fold

2. **Minify Files:**
   - Minify CSS and JavaScript for production
   - Use tools like UglifyJS or online minifiers

3. **Hosting:**
   - Deploy on Netlify, Vercel, or GitHub Pages (all free)
   - Enable CDN for faster global delivery

## Deployment

### GitHub Pages (Free)
1. Create a GitHub repository
2. Push your files
3. Enable GitHub Pages in repository settings
4. Your site will be live at `username.github.io/repository-name`

### Netlify (Free)
1. Sign up at netlify.com
2. Drag and drop your portfolio folder
3. Get instant deployment with custom domain support

### Vercel (Free)
1. Sign up at vercel.com
2. Import your GitHub repository
3. Auto-deploy on every commit

## File Structure

```
portfolio/
│
├── index.html          # Main HTML file
├── styles.css          # All styling
├── script.js           # JavaScript functionality
├── README.md           # This file
│
└── images/            # Create this folder
    ├── profile.jpg    # Your photo
    ├── project1.jpg   # Project images
    └── project2.jpg
```

## Support & Contact

For questions or issues with this portfolio template:
- Review the customization guide above
- Check browser console for JavaScript errors
- Ensure all file paths are correct

## Credits

**Design Inspiration:**
- Based on modern portfolio design principles
- Optimized for Media Science professionals

**Technologies:**
- HTML5
- CSS3 (Grid, Flexbox, Animations)
- Vanilla JavaScript (No frameworks required)
- Google Fonts (Inter)

## License

Free to use for personal and commercial projects.
Attribution appreciated but not required.

---

**Built with passion for Media Science professionals** ✨

Good luck with your portfolio! 🚀

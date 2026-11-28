# Advanced Features Guide

Enhance your portfolio with these professional features!

## 🎨 Visual Enhancements

### 1. Add a Favicon

Create your site icon:

**Tools:**
- [Favicon.io](https://favicon.io/) - Convert image to favicon
- [RealFaviconGenerator](https://realfavicongenerator.net/) - All formats

**Add to `<head>`:**
```html
<link rel="icon" type="image/x-icon" href="favicon.ico">
<link rel="apple-touch-icon" sizes="180x180" href="apple-touch-icon.png">
<link rel="icon" type="image/png" sizes="32x32" href="favicon-32x32.png">
<link rel="icon" type="image/png" sizes="16x16" href="favicon-16x16.png">
```

---

### 2. Loading Screen

Add a professional loading animation:

**HTML** (add after `<body>`):
```html
<div class="preloader" id="preloader">
    <div class="loader">
        <div class="spinner"></div>
        <p>Loading Portfolio...</p>
    </div>
</div>
```

**CSS** (add to styles.css):
```css
.preloader {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: var(--dark-bg);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 10000;
    transition: opacity 0.5s ease;
}

.preloader.fade-out {
    opacity: 0;
    pointer-events: none;
}

.loader {
    text-align: center;
}

.spinner {
    width: 60px;
    height: 60px;
    border: 4px solid var(--border-color);
    border-top-color: var(--primary-color);
    border-radius: 50%;
    animation: spin 1s linear infinite;
    margin: 0 auto 20px;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}
```

**JavaScript** (add to script.js):
```javascript
window.addEventListener('load', () => {
    const preloader = document.getElementById('preloader');
    setTimeout(() => {
        preloader.classList.add('fade-out');
        setTimeout(() => {
            preloader.style.display = 'none';
        }, 500);
    }, 1000);
});
```

---

### 3. Project Modal/Lightbox

Click to view project details in modal:

**HTML** (add before `</body>`):
```html
<div class="modal" id="projectModal">
    <div class="modal-content">
        <span class="modal-close">&times;</span>
        <img id="modalImage" src="" alt="">
        <div class="modal-info">
            <h2 id="modalTitle"></h2>
            <p id="modalDescription"></p>
            <div id="modalTags"></div>
        </div>
    </div>
</div>
```

**CSS**:
```css
.modal {
    display: none;
    position: fixed;
    z-index: 9999;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.95);
    overflow: auto;
}

.modal-content {
    position: relative;
    background: var(--dark-bg);
    margin: 50px auto;
    padding: 40px;
    width: 90%;
    max-width: 1000px;
    border: 1px solid var(--border-color);
}

.modal-close {
    position: absolute;
    top: 20px;
    right: 30px;
    font-size: 40px;
    color: var(--gray-text);
    cursor: pointer;
    transition: color 0.3s ease;
}

.modal-close:hover {
    color: var(--primary-color);
}

.modal-content img {
    width: 100%;
    max-height: 500px;
    object-fit: cover;
    margin-bottom: 30px;
}
```

**JavaScript**:
```javascript
// Add click handlers to project cards
document.querySelectorAll('.project-card').forEach(card => {
    card.addEventListener('click', function() {
        const title = this.querySelector('.project-title').textContent;
        const description = this.querySelector('.project-description').textContent;
        const image = this.querySelector('.project-image img')?.src || '';
        
        document.getElementById('modalTitle').textContent = title;
        document.getElementById('modalDescription').textContent = description;
        document.getElementById('modalImage').src = image;
        document.getElementById('projectModal').style.display = 'block';
    });
});

// Close modal
document.querySelector('.modal-close').addEventListener('click', () => {
    document.getElementById('projectModal').style.display = 'none';
});

window.addEventListener('click', (e) => {
    if (e.target.id === 'projectModal') {
        document.getElementById('projectModal').style.display = 'none';
    }
});
```

---

### 4. Animated Skill Bars

Visual representation of skills:

**HTML** (replace skills-grid):
```html
<div class="skills-bars">
    <div class="skill-bar">
        <div class="skill-info">
            <span>Photography</span>
            <span>95%</span>
        </div>
        <div class="skill-progress">
            <div class="skill-fill" data-width="95"></div>
        </div>
    </div>
    
    <div class="skill-bar">
        <div class="skill-info">
            <span>Video Editing</span>
            <span>90%</span>
        </div>
        <div class="skill-progress">
            <div class="skill-fill" data-width="90"></div>
        </div>
    </div>
    
    <!-- Add more skills -->
</div>
```

**CSS**:
```css
.skill-bar {
    margin-bottom: 25px;
}

.skill-info {
    display: flex;
    justify-content: space-between;
    margin-bottom: 8px;
    font-size: 14px;
}

.skill-progress {
    width: 100%;
    height: 8px;
    background: var(--accent-gray);
    border-radius: 4px;
    overflow: hidden;
}

.skill-fill {
    height: 100%;
    background: var(--primary-color);
    width: 0;
    transition: width 1.5s ease;
}
```

**JavaScript**:
```javascript
const skillBarsObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            const fills = entry.target.querySelectorAll('.skill-fill');
            fills.forEach(fill => {
                const width = fill.getAttribute('data-width');
                fill.style.width = width + '%';
            });
        }
    });
}, { threshold: 0.5 });

document.querySelectorAll('.skills-bars').forEach(section => {
    skillBarsObserver.observe(section);
});
```

---

## 📊 Analytics & Tracking

### 1. Google Analytics 4

**Setup:**
1. Go to [analytics.google.com](https://analytics.google.com)
2. Create account and property
3. Get Measurement ID (G-XXXXXXXXXX)

**Add to `<head>`:**
```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-XXXXXXXXXX"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'G-XXXXXXXXXX');
</script>
```

---

### 2. Event Tracking

Track user interactions:

**JavaScript**:
```javascript
// Track contact form submission
document.getElementById('contactForm').addEventListener('submit', () => {
    gtag('event', 'form_submit', {
        'event_category': 'Contact',
        'event_label': 'Contact Form'
    });
});

// Track social media clicks
document.querySelectorAll('.social-link').forEach(link => {
    link.addEventListener('click', function() {
        gtag('event', 'social_click', {
            'event_category': 'Social Media',
            'event_label': this.textContent
        });
    });
});

// Track project views
document.querySelectorAll('.project-card').forEach(card => {
    card.addEventListener('click', function() {
        const title = this.querySelector('.project-title').textContent;
        gtag('event', 'project_view', {
            'event_category': 'Projects',
            'event_label': title
        });
    });
});
```

---

### 3. Hotjar Heatmaps (Optional)

See how users interact with your site:

1. Sign up at [hotjar.com](https://hotjar.com)
2. Get tracking code
3. Add before `</head>`

---

## 📧 Contact Form Integration

### Option 1: EmailJS (Recommended - Free)

**Setup:**
1. Sign up at [emailjs.com](https://emailjs.com)
2. Create email service
3. Get Service ID, Template ID, and Public Key

**JavaScript**:
```javascript
// Initialize EmailJS
(function(){
    emailjs.init("YOUR_PUBLIC_KEY");
})();

// Handle form submission
document.getElementById('contactForm').addEventListener('submit', function(e) {
    e.preventDefault();
    
    const submitBtn = this.querySelector('.submit-button');
    submitBtn.textContent = 'SENDING...';
    submitBtn.disabled = true;
    
    emailjs.sendForm('YOUR_SERVICE_ID', 'YOUR_TEMPLATE_ID', this)
        .then(() => {
            alert('Message sent successfully!');
            this.reset();
            submitBtn.textContent = 'SEND MESSAGE';
            submitBtn.disabled = false;
        }, (error) => {
            alert('Failed to send message. Please try again.');
            submitBtn.textContent = 'SEND MESSAGE';
            submitBtn.disabled = false;
        });
});
```

---

### Option 2: FormSubmit (Easiest - Free)

**HTML** - Update form:
```html
<form action="https://formsubmit.co/your@email.com" method="POST" class="contact-form">
    <input type="hidden" name="_subject" value="New Portfolio Contact">
    <input type="hidden" name="_captcha" value="false">
    <input type="hidden" name="_next" value="https://yoursite.com/thanks.html">
    
    <!-- Your form fields -->
</form>
```

No JavaScript needed!

---

### Option 3: Netlify Forms

If hosted on Netlify:

**HTML**:
```html
<form name="contact" method="POST" data-netlify="true" class="contact-form">
    <input type="hidden" name="form-name" value="contact">
    <!-- Your form fields -->
</form>
```

---

## 🎬 Video Background (Hero Section)

Replace static hero with video:

**HTML**:
```html
<div class="hero-video-bg">
    <video autoplay muted loop playsinline>
        <source src="videos/hero-bg.mp4" type="video/mp4">
    </video>
    <div class="video-overlay"></div>
</div>
```

**CSS**:
```css
.hero-video-bg {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    overflow: hidden;
    z-index: 0;
}

.hero-video-bg video {
    min-width: 100%;
    min-height: 100%;
    object-fit: cover;
}

.video-overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.7);
}
```

---

## 🎨 Filter Projects by Category

**HTML** - Add buttons above projects:
```html
<div class="filter-buttons">
    <button class="filter-btn active" data-filter="all">ALL</button>
    <button class="filter-btn" data-filter="photography">PHOTOGRAPHY</button>
    <button class="filter-btn" data-filter="video">VIDEO</button>
    <button class="filter-btn" data-filter="design">DESIGN</button>
</div>
```

**CSS**:
```css
.filter-buttons {
    display: flex;
    gap: 15px;
    margin-bottom: 50px;
    flex-wrap: wrap;
}

.filter-btn {
    padding: 12px 30px;
    background: transparent;
    border: 2px solid var(--border-color);
    color: var(--gray-text);
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 1.5px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.filter-btn.active,
.filter-btn:hover {
    border-color: var(--primary-color);
    color: var(--light-text);
    background: rgba(220, 20, 60, 0.1);
}

.project-card.hide {
    display: none;
}
```

**JavaScript**:
```javascript
document.querySelectorAll('.filter-btn').forEach(button => {
    button.addEventListener('click', function() {
        // Update active button
        document.querySelectorAll('.filter-btn').forEach(btn => 
            btn.classList.remove('active'));
        this.classList.add('active');
        
        // Filter projects
        const filter = this.getAttribute('data-filter');
        document.querySelectorAll('.project-card').forEach(card => {
            if (filter === 'all' || card.getAttribute('data-category') === filter) {
                card.classList.remove('hide');
            } else {
                card.classList.add('hide');
            }
        });
    });
});
```

---

## 🌙 Dark/Light Mode Toggle

**HTML** - Add to navbar:
```html
<button class="theme-toggle" id="themeToggle">
    <span class="theme-icon">☀️</span>
</button>
```

**CSS**:
```css
.theme-toggle {
    background: transparent;
    border: 2px solid var(--border-color);
    color: var(--light-text);
    padding: 10px 15px;
    cursor: pointer;
    font-size: 20px;
    transition: all 0.3s ease;
}

body.light-mode {
    --dark-bg: #ffffff;
    --darker-bg: #f5f5f5;
    --light-text: #0a0a0a;
    --gray-text: #666666;
    --accent-gray: #e0e0e0;
    --border-color: #d0d0d0;
}
```

**JavaScript**:
```javascript
const themeToggle = document.getElementById('themeToggle');
const themeIcon = document.querySelector('.theme-icon');

themeToggle.addEventListener('click', () => {
    document.body.classList.toggle('light-mode');
    
    if (document.body.classList.contains('light-mode')) {
        themeIcon.textContent = '🌙';
        localStorage.setItem('theme', 'light');
    } else {
        themeIcon.textContent = '☀️';
        localStorage.setItem('theme', 'dark');
    }
});

// Load saved theme
if (localStorage.getItem('theme') === 'light') {
    document.body.classList.add('light-mode');
    themeIcon.textContent = '🌙';
}
```

---

## 📱 Progressive Web App (PWA)

Make your portfolio installable:

**1. Create manifest.json:**
```json
{
  "name": "Your Name - Portfolio",
  "short_name": "Portfolio",
  "description": "Media Science Portfolio",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#0a0a0a",
  "theme_color": "#dc143c",
  "icons": [
    {
      "src": "icon-192.png",
      "sizes": "192x192",
      "type": "image/png"
    },
    {
      "src": "icon-512.png",
      "sizes": "512x512",
      "type": "image/png"
    }
  ]
}
```

**2. Add to `<head>`:**
```html
<link rel="manifest" href="manifest.json">
<meta name="theme-color" content="#dc143c">
```

**3. Create service-worker.js:**
```javascript
const CACHE_NAME = 'portfolio-v1';
const urlsToCache = [
  '/',
  '/styles.css',
  '/script.js',
  '/images/profile.jpg'
];

self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => cache.addAll(urlsToCache))
  );
});

self.addEventListener('fetch', event => {
  event.respondWith(
    caches.match(event.request)
      .then(response => response || fetch(event.request))
  );
});
```

**4. Register service worker (in script.js):**
```javascript
if ('serviceWorker' in navigator) {
    navigator.serviceWorker.register('/service-worker.js');
}
```

---

## 🎯 Call-to-Action Improvements

### Floating Contact Button

**HTML**:
```html
<a href="#contact" class="floating-cta">
    <span>📩</span>
</a>
```

**CSS**:
```css
.floating-cta {
    position: fixed;
    bottom: 30px;
    right: 30px;
    width: 60px;
    height: 60px;
    background: var(--primary-color);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    box-shadow: 0 4px 20px rgba(220, 20, 60, 0.4);
    z-index: 999;
    transition: all 0.3s ease;
    text-decoration: none;
}

.floating-cta:hover {
    transform: scale(1.1);
    box-shadow: 0 6px 30px rgba(220, 20, 60, 0.6);
}
```

---

## 📸 Instagram Feed Integration

Show latest Instagram posts:

**Using Instafeed.js:**
```html
<script src="https://cdn.jsdelivr.net/npm/instafeed.js@2.0.0/dist/instafeed.min.js"></script>
<div id="instafeed"></div>

<script>
var feed = new Instafeed({
    accessToken: 'YOUR_ACCESS_TOKEN',
    limit: 6,
    template: '<a href="{{link}}"><img src="{{image}}" /></a>'
});
feed.run();
</script>
```

---

## 🎓 Testimonials Section

Add client testimonials:

**HTML**:
```html
<section class="testimonials">
    <div class="container">
        <h2 class="section-title">TESTIMONIALS</h2>
        <div class="testimonials-grid">
            <div class="testimonial-card">
                <p class="testimonial-text">
                    "Exceptional work! Professional and creative."
                </p>
                <div class="testimonial-author">
                    <strong>Client Name</strong>
                    <span>Company Name</span>
                </div>
            </div>
            <!-- More testimonials -->
        </div>
    </div>
</section>
```

---

## 🚀 Performance Enhancements

### 1. Lazy Loading
Already added in HTML:
```html
<img src="image.jpg" loading="lazy" alt="Description">
```

### 2. Image CDN
Use Cloudinary or ImageKit for optimized delivery

### 3. Minify Files
Before deployment:
- CSS Minifier: [cssminifier.com](https://cssminifier.com)
- JS Minifier: [javascript-minifier.com](https://javascript-minifier.com)

---

**These features will take your portfolio to the next level! Implement them gradually.** 🚀

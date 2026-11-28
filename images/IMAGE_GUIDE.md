# Image Guide for Your Portfolio

## Required Images

### 1. Profile Photo
- **Filename:** `profile.jpg` or `profile.png`
- **Recommended Size:** 800x1000px (4:5 aspect ratio)
- **Style:** Professional headshot with good lighting
- **Background:** Solid color or blurred background
- **Tips:** 
  - Dress professionally
  - Good lighting is crucial
  - Neutral or dark background works best with the red theme
  - Face should be clearly visible

### 2. Project Images
Add 3-6 project showcase images:

- **project1.jpg** - Event Photography showcase
- **project2.jpg** - Video Production work
- **project3.jpg** - Social Media content
- **project4.jpg** - Additional project
- **project5.jpg** - Additional project
- **project6.jpg** - Additional project

**Specifications:**
- **Size:** 1200x900px minimum (4:3 aspect ratio)
- **Format:** JPG or PNG
- **Quality:** High quality but optimized for web
- **Content:** Show your best work, screenshots, or behind-the-scenes

### 3. Optional Background Images
- **hero-bg.jpg** - Alternative hero section background (1920x1080px)
- **pattern.png** - Subtle pattern overlay

## Image Optimization

Before adding images to your portfolio:

1. **Resize Images:**
   - Use tools like Photoshop, GIMP, or online tools
   - Don't use images larger than necessary

2. **Compress Images:**
   - Use TinyPNG (tinypng.com)
   - Use Squoosh (squoosh.app)
   - Aim for under 200KB per image

3. **Format Selection:**
   - **JPG:** Photos and complex images
   - **PNG:** Graphics, logos, images with transparency
   - **WebP:** Modern format, best compression (optional)

## Free Image Resources

If you need placeholder or stock images:

### Photography:
- **Unsplash** (unsplash.com) - High-quality free photos
- **Pexels** (pexels.com) - Free stock photos and videos
- **Pixabay** (pixabay.com) - Free images and videos

### Design Assets:
- **Freepik** (freepik.com) - Vectors and graphics
- **Flaticon** (flaticon.com) - Icons

## How to Add Images

### Profile Photo:
In `index.html`, find this section (around line 46):
```html
<div class="profile-placeholder">
    <!-- Replace this entire div with: -->
    <img src="images/profile.jpg" alt="Your Name" 
         style="width: 100%; height: 100%; object-fit: cover;">
</div>
```

### Project Images:
In `index.html`, find each project card:
```html
<div class="project-image">
    <div class="project-placeholder">EVENT PHOTOGRAPHY</div>
    <!-- Replace the placeholder div with: -->
    <img src="images/project1.jpg" alt="Project Name" 
         style="width: 100%; height: 100%; object-fit: cover;">
</div>
```

## Image Naming Convention

Use descriptive, lowercase names with hyphens:
- ✅ `event-photography-sunset.jpg`
- ✅ `brand-video-campaign.jpg`
- ✅ `social-media-mockup.jpg`
- ❌ `IMG_1234.jpg`
- ❌ `My Project.jpg`

## Color Considerations

Since your portfolio uses a dark theme with red accents:
- Images with darker tones complement the design
- Avoid very bright or neon images
- Consider adding a subtle dark overlay to images if needed
- Red accents in images will blend nicely with the theme

## Responsive Images (Advanced)

For better performance, consider using responsive images:

```html
<img 
    src="images/project1.jpg" 
    srcset="images/project1-small.jpg 600w,
            images/project1-medium.jpg 1200w,
            images/project1-large.jpg 1920w"
    sizes="(max-width: 600px) 100vw,
           (max-width: 1200px) 50vw,
           33vw"
    alt="Project Description"
>
```

## Copyright & Usage Rights

⚠️ **Important:**
- Only use images you have rights to use
- Your own work is always safe
- Check licenses for stock photos
- Give credit when required
- Never use copyrighted material without permission

## Quick Checklist

Before publishing your portfolio:
- [ ] Added professional profile photo
- [ ] Added at least 3 project images
- [ ] All images are optimized and compressed
- [ ] All images have descriptive alt text
- [ ] Tested on mobile devices
- [ ] All images load correctly
- [ ] No broken image links

---

**Need Help?**
Refer to the main README.md for more customization options.

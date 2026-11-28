# How to Add Your Images to the Portfolio

## 📥 Step 1: Download Images from Google Drive

1. Go to your Google Drive folder: https://drive.google.com/drive/folders/1p5kp2uXom5l2Fmq9rY1smabXRzGnMEkl
2. Select all the images you want to use
3. Click the three dots (⋮) or right-click
4. Choose "Download"
5. The images will download as a ZIP file or individual files

## 📁 Step 2: Organize Downloaded Images

Create this folder structure in your `images` folder:

```
images/
├── profile.jpg              (Your professional photo from CV)
├── resume.jpg              (Your CV/resume image if needed)
├── project1-event.jpg      (Event photography sample)
├── project2-video.jpg      (Video production sample)
├── project3-social.jpg     (Social media work sample)
└── ... (more project images)
```

## 🎨 Step 3: Recommended Image Names

Based on your CV, name your images like this:

### Profile Photo
- **File:** `profile.jpg`
- **Use for:** Hero section profile image
- **Size:** 800x1000px recommended

### Project Images
- **File:** `project1-event-photography.jpg`
- **Use for:** Event Photography project card
- **Description:** Your best event photography shot

- **File:** `project2-brand-campaign.jpg`
- **Use for:** Video Production/Brand Campaign
- **Description:** Screenshot or still from video work

- **File:** `project3-social-media.jpg`
- **Use for:** Social Media Strategy project
- **Description:** Social media graphics or campaign mockup

### Additional Images (optional)
- `about-photo.jpg` - Casual/alternative photo
- `achievement-photography.jpg` - 1st Prize photography image
- `work-process.jpg` - Behind the scenes shots

## ⚙️ Step 4: Edit HTML to Add Images

### A. Add Profile Photo

Find this section in `index.html` (around line 48):

```html
<div class="profile-placeholder">
    <!-- Add your professional photo here -->
</div>
```

**Replace with:**
```html
<img src="images/profile.jpg" alt="Abdul Moiz Amir Siddiqui" 
     style="width: 100%; height: 100%; object-fit: cover;">
```

### B. Add Project Images

#### Project 1 - Event Photography
Find (around line 90):
```html
<div class="project-image">
    <div class="project-placeholder">EVENT PHOTOGRAPHY</div>
</div>
```

**Replace with:**
```html
<div class="project-image">
    <img src="images/project1-event-photography.jpg" 
         alt="Event Photography Work" 
         style="width: 100%; height: 100%; object-fit: cover;">
</div>
```

#### Project 2 - Brand Campaign
Find similar section for Project 2 and replace with:
```html
<div class="project-image">
    <img src="images/project2-brand-campaign.jpg" 
         alt="Brand Campaign Video Production" 
         style="width: 100%; height: 100%; object-fit: cover;">
</div>
```

#### Project 3 - Social Media Strategy
Find similar section for Project 3 and replace with:
```html
<div class="project-image">
    <img src="images/project3-social-media.jpg" 
         alt="Social Media Strategy Work" 
         style="width: 100%; height: 100%; object-fit: cover;">
</div>
```

## 🖼️ Image Optimization Before Adding

Before adding images to your portfolio:

### 1. Resize Images
Use free tools like:
- **Windows Photos App** (built-in)
- **GIMP** (free download)
- **Photopea** (online, free) - photopea.com
- **Squoosh** (online, free) - squoosh.app

**Recommended sizes:**
- Profile photo: 800x1000px (portrait)
- Project images: 1200x800px (landscape)
- Resume image: Original size is fine

### 2. Compress Images
Use these free tools:
- **TinyPNG** - tinypng.com
- **Squoosh** - squoosh.app
- **Compressor.io** - compressor.io

**Target file size:** Under 500KB per image

### 3. Convert to Web-Friendly Format
- **JPG** for photos (90% quality)
- **PNG** for graphics with text or transparency
- **WebP** for best compression (optional, modern browsers)

## 🎯 Quick Copy-Paste Commands

### Copy Images to Portfolio Folder (PowerShell)

If your images are in Downloads:

```powershell
# Navigate to your downloads folder (adjust path if needed)
cd "$env:USERPROFILE\Downloads"

# Copy images to portfolio folder
Copy-Item "*.jpg" -Destination "c:\Users\ayaan\Desktop\ams portfolio\images\"
Copy-Item "*.png" -Destination "c:\Users\ayaan\Desktop\ams portfolio\images\"
```

### Or use File Explorer:
1. Open File Explorer
2. Navigate to Downloads
3. Select all images
4. Copy (Ctrl+C)
5. Navigate to: `c:\Users\ayaan\Desktop\ams portfolio\images\`
6. Paste (Ctrl+V)

## ✅ After Adding Images - Checklist

- [ ] All images are in the `images` folder
- [ ] Images are properly named (no spaces, lowercase)
- [ ] Profile photo is added to hero section
- [ ] At least 3 project images are added
- [ ] Images are compressed/optimized
- [ ] All images load correctly in browser
- [ ] Mobile view shows images properly
- [ ] No broken image links (check browser console)

## 🔍 Troubleshooting

### Images Not Showing?

**Check #1: File Path**
Make sure the path is correct:
- ✅ `images/profile.jpg`
- ❌ `Images/profile.jpg` (capital I)
- ❌ `image/profile.jpg` (missing s)

**Check #2: File Extension**
Check actual file extension:
- Right-click image → Properties → Type
- Some files might be `.jpeg` not `.jpg`

**Check #3: File Name**
- No spaces in file names
- Use hyphens instead: `event-photography.jpg`
- Not: `event photography.jpg`

**Check #4: Browser Cache**
- Hard refresh: `Ctrl + F5` (Windows)
- Or open in Incognito/Private mode

### Images Too Large/Slow Loading?

Compress them more:
1. Go to tinypng.com
2. Upload image
3. Download compressed version
4. Replace in `images` folder

## 📝 Template for Quick Edits

Copy this template and fill in your image names:

```html
<!-- Hero Profile Image -->
<img src="images/YOUR-PROFILE-IMAGE.jpg" alt="Abdul Moiz" 
     style="width: 100%; height: 100%; object-fit: cover;">

<!-- Project 1 Image -->
<img src="images/YOUR-PROJECT1-IMAGE.jpg" alt="Project Description" 
     style="width: 100%; height: 100%; object-fit: cover;">

<!-- Project 2 Image -->
<img src="images/YOUR-PROJECT2-IMAGE.jpg" alt="Project Description" 
     style="width: 100%; height: 100%; object-fit: cover;">

<!-- Project 3 Image -->
<img src="images/YOUR-PROJECT3-IMAGE.jpg" alt="Project Description" 
     style="width: 100%; height: 100%; object-fit: cover;">
```

## 🎨 Alternative: Use Placeholder Service (Temporary)

If you don't have images ready yet, use placeholder service:

```html
<!-- Temporary placeholder -->
<img src="https://via.placeholder.com/1200x800/dc143c/ffffff?text=Event+Photography" 
     alt="Project Placeholder" 
     style="width: 100%; height: 100%; object-fit: cover;">
```

Replace with real images when ready.

## 🚀 Next Steps

After adding images:

1. **Test in Browser**
   - Open `index.html`
   - Check all images load
   - Verify mobile view

2. **Optimize Further**
   - Use WebP format for better compression
   - Add lazy loading for performance

3. **Deploy**
   - Follow `DEPLOYMENT_GUIDE.md`
   - Upload to Netlify or GitHub Pages

---

**Need help? The images should be in your Google Drive. Download them and follow this guide!** 📸✨

---

## 🆘 Still Stuck?

If you're having trouble:

1. Check the browser console for errors (F12 → Console tab)
2. Make sure file names match exactly (case-sensitive on some systems)
3. Verify images are actually in the `images` folder
4. Try renaming files to simple names: `photo1.jpg`, `photo2.jpg`, etc.

**Pro Tip:** Start with just one image (profile photo) first, make sure it works, then add the rest!

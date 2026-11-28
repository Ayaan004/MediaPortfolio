# Deployment Guide

This guide will help you publish your portfolio online for free!

## 🚀 Quick Deploy Options

### Option 1: Netlify (Recommended - Easiest)

**Why Netlify?**
- ✅ Completely free
- ✅ Drag and drop deployment
- ✅ Custom domain support
- ✅ Automatic HTTPS
- ✅ No command line needed

**Steps:**
1. Go to [netlify.com](https://netlify.com)
2. Sign up for free (use GitHub, GitLab, or email)
3. Click "Add new site" → "Deploy manually"
4. Drag your entire portfolio folder into the upload area
5. Wait 30 seconds - Done! You'll get a URL like: `your-site.netlify.app`

**Custom Domain (Optional):**
- Go to Site settings → Domain management
- Add your custom domain
- Follow DNS instructions

---

### Option 2: GitHub Pages (Free)

**Why GitHub Pages?**
- ✅ Free forever
- ✅ Integrates with version control
- ✅ Professional workflow
- ✅ Custom domain support

**Steps:**

1. **Create GitHub Account**
   - Go to [github.com](https://github.com)
   - Sign up for free

2. **Create Repository**
   - Click "New repository"
   - Name it: `portfolio` (or any name)
   - Make it Public
   - Don't initialize with README
   - Click "Create repository"

3. **Upload Files**
   
   **Method A: Using GitHub Web Interface (Easier)**
   - Click "uploading an existing file"
   - Drag all your portfolio files
   - Click "Commit changes"

   **Method B: Using Git Command Line**
   ```bash
   cd "c:\Users\ayaan\Desktop\ams portfolio"
   git init
   git add .
   git commit -m "Initial portfolio commit"
   git branch -M main
   git remote add origin https://github.com/yourusername/portfolio.git
   git push -u origin main
   ```

4. **Enable GitHub Pages**
   - Go to repository Settings
   - Scroll to "Pages" section
   - Source: Deploy from branch
   - Branch: `main` / root
   - Click Save

5. **Access Your Site**
   - Your site will be live at: `https://yourusername.github.io/portfolio`
   - Wait 2-3 minutes for first deployment

**Custom Domain:**
- Settings → Pages → Custom domain
- Add your domain and follow instructions

---

### Option 3: Vercel (Fast & Professional)

**Why Vercel?**
- ✅ Lightning fast
- ✅ Automatic deployments
- ✅ Great analytics
- ✅ Custom domains

**Steps:**
1. Go to [vercel.com](https://vercel.com)
2. Sign up with GitHub
3. Click "Add New Project"
4. Import your GitHub repository (or upload files)
5. Click "Deploy"
6. Done! You'll get: `your-site.vercel.app`

---

### Option 4: Render (Alternative)

**Steps:**
1. Go to [render.com](https://render.com)
2. Sign up for free
3. New → Static Site
4. Connect GitHub or upload files
5. Deploy

---

## 🌐 Custom Domain Setup

### Buy a Domain
Recommended registrars:
- **Namecheap** (namecheap.com) - $8-12/year
- **Google Domains** (domains.google) - $12/year
- **GoDaddy** (godaddy.com) - $10-20/year
- **Hostinger** (hostinger.com) - $8-10/year

### Connect Domain to Netlify
1. Netlify Dashboard → Domain settings
2. Add custom domain
3. Update DNS at your registrar:
   - Add CNAME record: `www` → `your-site.netlify.app`
   - Add A record: `@` → `75.2.60.5`
4. Wait 24-48 hours for DNS propagation

### Connect Domain to GitHub Pages
1. GitHub repo → Settings → Pages → Custom domain
2. Enter your domain: `yourdomain.com`
3. At your registrar, add DNS records:
   - CNAME: `www` → `yourusername.github.io`
   - A records for apex domain:
     - `185.199.108.153`
     - `185.199.109.153`
     - `185.199.110.153`
     - `185.199.111.153`

---

## ✅ Pre-Deployment Checklist

Before going live, make sure:

### Content Check
- [ ] All personal information is updated
- [ ] Contact links work correctly
- [ ] Social media links are correct
- [ ] No placeholder text remains
- [ ] All project descriptions are filled in
- [ ] Images are added (or placeholders look intentional)

### Technical Check
- [ ] All images are optimized and compressed
- [ ] Contact form is configured (if using)
- [ ] All links open in correct target (_blank for external)
- [ ] Favicon added (optional but recommended)
- [ ] Meta tags updated for SEO

### Cross-Browser Testing
- [ ] Tested in Chrome
- [ ] Tested in Firefox
- [ ] Tested in Safari (if on Mac)
- [ ] Tested in Edge
- [ ] Tested on mobile device

### Performance
- [ ] Images under 500KB each
- [ ] Page loads in under 3 seconds
- [ ] No console errors in browser

---

## 📱 Testing Your Live Site

After deployment:

1. **Test on Multiple Devices**
   - Desktop (Windows/Mac)
   - Mobile (iOS/Android)
   - Tablet

2. **Test All Links**
   - Navigation links
   - Social media links
   - Email link
   - Phone link
   - External links

3. **Test Contact Form**
   - Submit a test message
   - Verify you receive it

4. **Check Loading Speed**
   - Use [PageSpeed Insights](https://pagespeed.web.dev/)
   - Aim for 90+ score

---

## 🔧 Post-Deployment Updates

### Updating Your Site

**Netlify:**
- Just drag new files to Netlify dashboard
- Or connect to GitHub for auto-deployment

**GitHub Pages:**
- Push new changes to GitHub
- Site updates automatically in 1-2 minutes

**Vercel:**
- Push to GitHub = automatic deployment
- Or upload new files manually

---

## 📊 Optional Enhancements

### Add Google Analytics
1. Go to [analytics.google.com](https://analytics.google.com)
2. Create account and property
3. Get tracking ID
4. Add before `</head>` in index.html:
```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=YOUR-GA-ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'YOUR-GA-ID');
</script>
```

### Add Favicon
1. Create 32x32px icon (use [favicon.io](https://favicon.io))
2. Add to root folder
3. Add to `<head>`:
```html
<link rel="icon" type="image/x-icon" href="favicon.ico">
```

### SEO Optimization
Add to `<head>` section:
```html
<meta name="description" content="Portfolio of [Your Name] - Media Science Graduate specializing in photography, video production, and digital marketing.">
<meta name="keywords" content="media science, portfolio, photography, video production, digital marketing">
<meta name="author" content="Your Name">

<!-- Open Graph for social media -->
<meta property="og:title" content="Your Name - Media Science Portfolio">
<meta property="og:description" content="Your portfolio description">
<meta property="og:image" content="URL to your preview image">
<meta property="og:url" content="https://yoursite.com">

<!-- Twitter Card -->
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="Your Name - Portfolio">
<meta name="twitter:description" content="Your portfolio description">
<meta name="twitter:image" content="URL to your preview image">
```

---

## 🆘 Troubleshooting

### Site Not Loading
- Wait 5-10 minutes after deployment
- Check deployment logs for errors
- Clear browser cache (Ctrl + F5)

### Images Not Showing
- Check file paths are correct
- Ensure images are in `images/` folder
- Check image file extensions (.jpg vs .jpeg)
- Verify images uploaded to hosting

### Form Not Working
- Verify FormSubmit/EmailJS is configured
- Check email address is correct
- Look for console errors in browser

### Mobile Layout Issues
- Test specific viewport sizes
- Check media queries in CSS
- Verify responsive images work

### Custom Domain Not Working
- Wait 24-48 hours for DNS propagation
- Verify DNS records at registrar
- Check SSL certificate is active

---

## 📈 Promoting Your Portfolio

After deployment:

1. **Share on Social Media**
   - LinkedIn (most important)
   - Instagram
   - Twitter
   - Facebook

2. **Add to Your Profiles**
   - LinkedIn profile header
   - Email signature
   - Business cards
   - Resume

3. **Submit to Directories**
   - Behance
   - Dribbble (for designers)
   - LinkedIn Portfolio section

4. **Network**
   - Share with potential clients
   - Share in relevant communities
   - Share with alumni networks

---

## 🎯 Success Metrics

Track these after launch:
- Visitors per month
- Bounce rate
- Most viewed projects
- Contact form submissions
- Link clicks (social media)

---

## 🔄 Regular Maintenance

Monthly:
- [ ] Update projects with new work
- [ ] Check all links still work
- [ ] Review analytics
- [ ] Update skills if learned new ones

Quarterly:
- [ ] Refresh project images
- [ ] Update work experience
- [ ] Review and optimize performance

---

**Congratulations! Your portfolio is now live! 🎉**

Share it with the world and start landing those opportunities!

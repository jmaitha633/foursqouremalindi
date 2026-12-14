CHRIST WORSHIP & HEALING MINISTRIES — TARGETED FIXES

This ZIP contains only the active files that should be replaced in the connected GitHub repository.

FILES AND DESTINATIONS
1. src/index.js       -> replace repository file src/index.js
2. public/admin.js    -> replace repository file public/admin.js
3. public/site.js     -> replace repository file public/site.js

WHAT CHANGED
- Public events query now understands both YYYY-MM-DD and MM/DD/YYYY event dates. This fixes dates such as 12/15/2026 being incorrectly filtered out.
- Cloudinary browser upload no longer sends an undefined allowed_formats parameter. It validates supported file extensions and size before upload.
- Public photo and video cards now include links to open the original media.
- Public content errors are shown consistently in event, announcement, photo, and video sections.

SUPPORTED UPLOADS
Photos: JPG/JPEG, PNG, WEBP, GIF (up to 10 MB)
Videos: MP4, WEBM, MOV (up to 100 MB)

IMPORTANT
- Do not replace the whole repository with this ZIP. Copy only these three files to the exact paths above.
- Do not change wrangler.jsonc, migrations, D1 tables, secrets, or admin authentication.
- Announcements already have published=1 in D1 and the existing public API query selects published announcements. If they still do not appear after deploying these files, open /api/public in the browser and inspect whether its JSON includes the announcements array; this separates an API/deployment issue from a browser cache issue.

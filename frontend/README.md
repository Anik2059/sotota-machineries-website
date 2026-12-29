# Preserved standalone frontend pages

This folder restores the 12 standalone HTML pages from the original uploaded project. Their existing page layouts are preserved; the public phone/WhatsApp number and Facebook page link were updated to the verified business details in the project brief.

## Which frontend is active?

The V3 application is a Flask/Jinja application. The frontend currently served by the Flask application is in `../backend/templates/`, with CSS, JavaScript and images in `../backend/static/`. That is the frontend connected to Neon, the product database, inquiry inbox and AI assistant.

The files in this folder are preserved legacy standalone pages for reference/design reuse. They are not currently wired to the Flask APIs or Neon database. Do not deploy this folder as a separate live site unless it is deliberately integrated and tested.

## Admin security

`admin.html` has been replaced by a safe link to `/admin/login`. The original static page contained a hardcoded browser-side password and localStorage-only admin access, neither of which is suitable for production.

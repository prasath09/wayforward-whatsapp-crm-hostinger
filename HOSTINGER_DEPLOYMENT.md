# Wayforward CRM v0.16.12 STAGING — Hostinger / Coolify
Upload the extracted contents to a separate hostinger branch, preserving main. This package is a static frontend served by Nginx. No npm installation is needed.

Coolify: Private Git Repository (Deploy Key), branch hostinger, build pack Dockerfile, base directory /, Dockerfile location /Dockerfile, exposed port 80. Leave custom install/build/start commands empty. Configure runtime variables (not build-time secrets):

- WAYFORWARD_API_ORIGIN: actual backend origin, e.g. https://api.example.com
- MAIN_CRM_ORIGIN: actual Main CRM origin, e.g. https://crm.example.com
- WHATSAPP_CRM_ORIGIN: actual WhatsApp CRM origin, e.g. https://whatsapp.example.com

Examples are not real deployment URLs. Use separate origins for the two frontends; set all three on both apps. The startup script rejects missing values and paths. HTTPS is required before real login or client data use; temporary HTTP addresses may be used only for non-sensitive connectivity checks. Never put passwords, admin keys or Meta tokens in frontend configuration. Backend WAYFORWARD_FRONTEND_ORIGIN must equal WHATSAPP_CRM_ORIGIN, and MAIN_CRM_FRONTEND_ORIGIN must equal MAIN_CRM_ORIGIN (no trailing slash). Redeploy backend after changing its origin settings. Keep WhatsApp in test mode and existing live webhook unchanged. Docker runtime/browser and integration tests are pending.

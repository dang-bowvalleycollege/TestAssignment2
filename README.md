# Resume Website — Docker + HTTPS

Resume site for Malik Rabb, deployed with Docker and served over **HTTP** and **HTTPS**.

## Requirements

- [Docker](https://docs.docker.com/get-docker/)
- (Optional) [Docker Compose](https://docs.docker.com/compose/install/)

## Run with Docker Compose

```bash
docker compose up --build
```

- **HTTP:** http://localhost  
- **HTTPS:** https://localhost (browser will warn about self-signed certificate — choose “Advanced” → “Proceed” for local testing)

## Run with Docker only

```bash
docker build -t resume-website .
docker run -p 80:80 -p 443:443 resume-website
```

## Deploy from GitHub

1. Push this repo to your GitHub repository.
2. On your server or CI (e.g. GitHub Actions), clone the repo and run:

   ```bash
   git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
   cd YOUR_REPO
   docker compose up --build -d
   ```

3. For production HTTPS with a real domain, replace the self-signed certificate with one from [Let’s Encrypt](https://letsencrypt.org/) and mount the certs into the container (e.g. via volumes in `docker-compose.yml`).

## Project structure

- `index.html` — Resume page
- `styles.css` — Styles
- `nginx.conf` — Nginx config (HTTP on 80, HTTPS on 443)
- `Dockerfile` — Image that builds the site and generates a self-signed SSL cert
- `docker-compose.yml` — Run the app with ports 80 and 443

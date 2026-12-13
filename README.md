\# Jenkins DevSecOps Capstone Project



A secure CI/CD project demonstrating container security, automated vulnerability scanning, and Dynamic Application Security Testing (DAST).



\## Project Overview



This project demonstrates how security testing can be integrated into a CI/CD workflow using Jenkins, Docker, Trivy, and OWASP ZAP.



\## Technologies Used



\- Jenkins – CI/CD automation

\- Docker – Containerization

\- Nginx – Web server

\- Trivy – Container vulnerability scanning

\- OWASP ZAP – Dynamic Application Security Testing (DAST)

\- Git \& GitHub – Version control



\## Project Architecture



GitHub → Jenkins → Build → Security Scanning → Security Gate → Deployment



\## Security Implementation



\### 1. Container Security – Trivy



\- Scanned the Docker image using Trivy.

\- Initial scan reported 4 vulnerabilities.

\- Updated Alpine packages using `apk upgrade --no-cache`.

\- Rebuilt and rescanned the Docker image.

\- Final scan reported 0 vulnerabilities.



\### 2. Dynamic Application Security Testing – OWASP ZAP



\- Performed baseline security scans against the local application.

\- Configured HTTP security headers in Nginx.

\- Improved Content Security Policy.

\- Final scan results:

&#x20; - PASS: 67

&#x20; - FAIL-NEW: 0

&#x20; - WARN-NEW: 1



The remaining warning relates to cacheable public static content.



\## Application Security Headers



\- X-Frame-Options

\- X-Content-Type-Options

\- Referrer-Policy

\- Content-Security-Policy

\- Permissions-Policy

\- Cross-Origin-Opener-Policy

\- Cross-Origin-Resource-Policy

\- Cross-Origin-Embedder-Policy



\## Project Structure



```text

jenkins-devsecops-capstone/

├── app/

│   ├── index.html

│   ├── robots.txt

│   └── sitemap.xml

├── reports/

│   ├── trivy-report.json

│   ├── trivy-report-clean.json

│   ├── trivy-remediation-summary.txt

│   ├── zap-final-report.html

│   ├── zap-report.html

│   └── zap.yaml

├── security/

│   └── default.conf

├── Dockerfile

├── docker-compose.yml

└── .gitignore

```



\## Run the Application



Build the Docker image:



```bash

docker build --no-cache -t devsecops-app:latest .

```



Run the container:



```bash

docker run -d --name devsecops-web -p 8081:80 devsecops-app:latest

```



Open:



http://localhost:8081



\## Security Scan Reports



The `reports/` directory contains the Trivy and OWASP ZAP scan reports.



\## Project Status



\- Docker application built and running.

\- Trivy container scanning completed.

\- OWASP ZAP baseline scanning completed.

\- Nginx security headers configured.

\- Project uploaded to GitHub.



\*\*Note:\*\* Jenkins pipeline automation and SonarQube SAST integration are planned next. The current scan results do not guarantee that the application is completely secure.



\## Author



Mahnoor Mirza



GitHub: https://github.com/mirzadeveloperind-code


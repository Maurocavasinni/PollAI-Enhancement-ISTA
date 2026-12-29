[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![FOSSA Status](https://app.fossa.com/api/projects/git%2Bgithub.com%2FAndreaPanza18%2FPollAI-Enhancement.svg?type=shield&issueType=license)](https://app.fossa.com/projects/git%2Bgithub.com%2FAndreaPanza18%2FPollAI-Enhancement?ref=badge_shield&issueType=license)
[![FOSSA Status](https://app.fossa.com/api/projects/git%2Bgithub.com%2FAndreaPanza18%2FPollAI-Enhancement.svg?type=shield&issueType=security)](https://app.fossa.com/projects/git%2Bgithub.com%2FAndreaPanza18%2FPollAI-Enhancement?ref=badge_shield&issueType=security)
[![Code Coverage](https://codecov.io/gh/AndreaPanza18/PollAI-Enhancement/branch/main/graph/badge.svg)](https://codecov.io/gh/AndreaPanza18/PollAI-Enhancement)

# 🐔 PollAI-Enhancement 🐔

PollAI-Enhancement is a software engineering project focused on improving the quality, dependability, maintainability, and sustainability of PollAI, a web-based application designed to support poultry businesses.

[**PollAI**](https://github.com/Peppe-elefante/PollAI) and [**PollAI-FIA**](https://github.com/Peppe-elefante/PollAI-FIA) are the original repository of the project that was made for the lectures "Ingegneria del Software" and "Fondamenti di Intelligenza Artificiale" at the University of Salerno.   

The platform provides tools for managing poultry farms, monitoring production, managing inventory, and forecasting egg production through an Artificial Intelligence module.

The project brings together software engineering practices and advanced development techniques to improve the overall architecture and lifecycle of the original application as request from the lectures of "Ingegneria del Software: Tecniche Avanzate", "Sustainable Software Engineering" and "Software Dependability" at the University of Salerno.

**Project Documentation:** [Google Drive – Project Documentation](https://drive.google.com/drive/folders/1Er5DO_YvrZctdJgfs0FnJ5a0eEIMODHU?usp=sharingK)

**Live Application:** [PollAI-Enhancement](https://pollai-enhancement.onrender.com/)

---

## 💾 Ingegneria del Software: Tecniche Avanzate

**TO DO**

---


# 🚀 Installation and Execution 

---

## ✨ Requirements

Before running the application, ensure that the following components are installed:

- [Git](https://git-scm.com/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- Access to a MySQL database instance.

---

## 📅 Clone Project

```bash
git clone https://github.com/Maurocavasinni/PollAI-Enhancement-ISTA.git
cd PollAI-Enhancement
```

---

## 📃 Create an .env file

Go to the root of the project and create a `secrets.env` file from the provided example.

**Windows (PowerShell):**

```powershell
Copy-Item secrets.env.example secrets.env
```

**Linux / macOS:**

```bash
cp secrets.env.example secrets.env
```

Open `secrets.env` and configure the database connection parameters:

```properties
SPRING_DATASOURCE_URL=jdbc:mysql://your-host:3306/your-database
SPRING_DATASOURCE_USERNAME=your_username
SPRING_DATASOURCE_PASSWORD=your_password

EUREKA_PORT=8761
UOVA_SERVICE_PORT=8050
BACKEND_PORT=8060
FRONTEND_PORT=8081
```

Replace the placeholder values with the connection details of your MySQL instance.

**Important:** The MySQL database is hosted externally and is not included in the Docker Compose configuration. Make sure the database is accessible before starting the application.

Do not commit `secrets.env` or expose database credentials in the repository.

---

## 🐳 Open Docker Desktop

From the repository root, execute:

```bash
docker compose up --build
```

Docker Compose will automatically build and start the three application services:

| Service | Description | Port |
|---|---|---|
| `webapp` | Main PollAI application | `8060` |
| `eureka` | Service discovery | `8761` |
| `uova-service` | AI prediction microservice | `8050` |

The services communicate through the Docker Compose internal network.

---

## 👁️‍🗨️ Verify the services

Check the status of the containers:

```bash
docker compose ps
```

Inspect application logs:

```bash
docker compose logs -f
```

The application endpoints are:

- **PollAI Web Application:** http://localhost:8060
- **Eureka Dashboard:** http://localhost:8761
- **UovaService Health Check:** http://localhost:8050/health

---

## 🛑 Stop the application

To stop and remove the containers and the associated Compose network, execute:

```bash
docker compose down
```

To rebuild the images after modifying the source code:

```bash
docker compose up --build 
```

---

# 📃 License

This project is distributed under the [MIT License](LICENSE).


For further details about third-party dependencies, license compatibility assessments, technical verifications, and accepted licensing decisions, please refer to the following document:
[**Third-Party License Decisions**](THIRD-PARTY-NOTICES.md)

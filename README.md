# Employee Management System – AWS DevOps Project

## Project Overview

The Employee Management System is a web-based application that allows users to manage employee records using CRUD (Create, Read, Update, Delete) operations.

The application is deployed on AWS using a multi-tier architecture with Flask, Docker, Nginx, Amazon EC2, Amazon RDS, and an Application Load Balancer.

## Architecture

```text
                 Users
                   |
                   v
        Application Load Balancer
                   |
                   v
             Web EC2
              (Nginx)
                   |
                   v
             App EC2
          (Flask + Docker)
                   |
                   v
             Amazon RDS
              (MySQL)
```

## Technologies Used

### AWS Services
- Amazon VPC
- Amazon EC2
- Amazon RDS (MySQL)
- Application Load Balancer (ALB)
- Security Groups
- Subnets
- Internet Gateway

### DevOps & Application Tools
- Terraform – Infrastructure as Code
- Docker – Application containerization
- Git & GitHub – Version control
- Linux – Server administration
- Nginx – Web server and reverse proxy
- Python Flask – Backend API
- HTML, CSS, JavaScript – Frontend
- MySQL – Database

## Features

- Add new employees
- View employee records
- Edit employee information
- Delete employee records
- REST API using Flask
- MySQL database integration
- Docker-based backend deployment
- Nginx reverse proxy configuration
- AWS Load Balancer integration

## Project Structure

```text
employee-management-aws-devops/
│
├── backend/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
│
├── frontend/
│   └── index.html
│
├── terraform/
│   ├── alb.tf
│   ├── vpc.tf
│   ├── subnets.tf
│   ├── security_groups.tf
│   ├── route_tables.tf
│   ├── internet_gateway.tf
│   ├── listener.tf
│   ├── target_group.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── docker/
├── jenkins/
├── docs/
├── .gitignore
└── README.md
```

## Application API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/health` | Health check |
| GET | `/api/employees` | Get all employees |
| POST | `/api/employees` | Add employee |
| PUT | `/api/employees/{id}` | Update employee |
| DELETE | `/api/employees/{id}` | Delete employee |

## Deployment Overview

1. Configure AWS infrastructure.
2. Deploy the Web EC2 and App EC2 instances.
3. Configure Amazon RDS MySQL.
4. Configure the Flask backend and database connection.
5. Build and run the backend Docker container.
6. Configure Nginx to serve the frontend and proxy API requests.
7. Configure the Application Load Balancer.
8. Access the application through the ALB DNS endpoint.

## Environment Variables

Configure database credentials through environment variables. Do not commit `.env` files or credentials to GitHub.

```env
DB_HOST=your-rds-endpoint
DB_USER=your-database-username
DB_PASSWORD=your-database-password
DB_NAME=employee_db
```

## Future Enhancements

- Jenkins CI/CD pipeline
- Automated deployment
- HTTPS with SSL certificate
- Monitoring and logging
- Improved frontend user interface

## Author

**Tilak Darji**

GitHub: [Tilak-Darji](https://github.com/Tilak-Darji)

---

This project demonstrates practical experience with AWS infrastructure, Terraform, Docker, Linux, Nginx, Flask APIs, MySQL, and GitHub.

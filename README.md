

# EverythingMart - Microservices E-Commerce Platform

A complete microservices-based e-commerce platform with CI/CD pipeline.

## Architecture
- **User Service**: User authentication and management
- **Product Service**: Product catalog management
- **Order Service**: Order processing
- **Payment Service**: Payment processing
- **Notification Service**: Email notifications
- **Frontend**: React-based UI

## Tech Stack
- Backend: Java 21 , Spring Boot 3.x
- Frontend: React 18, TypeScript
- Database: PostgreSQL
- Message Queue: Apache Kafka
- Containerization: Docker
- Orchestration: Kubernetes
- CI/CD: GitHub Actions / Jenkins

## Quick Start

### Using Docker Compose:
``````bash
docker-compose up -d
``````

## Services URLs
- User Service: http://localhost:8081
- Product Service: http://localhost:8082
- Order Service: http://localhost:8083
- Payment Service: http://localhost:8084
- Notification Service: http://localhost:8085
- Frontend: http://localhost:3000
"@ | Out-File -FilePath README.md -Encoding UTF8

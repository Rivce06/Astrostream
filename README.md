# AstroStream

AstroStream is a real-time astronomical data processing platform built on Google Cloud Platform (GCP). It leverages modern cloud-native technologies to ingest, process, and analyze astronomical data streams.

## Project Phases

### Phase 1: Infrastructure Setup
- **Workload Identity Federation**: Secure CI/CD with GitHub Actions
- **GKE Cluster**: Kubernetes cluster for microservices deployment
- **Data Lake**: BigQuery dataset and Cloud Storage for data storage
- **Ingestion Pipeline**: Pub/Sub topic for data ingestion
- **ArgoCD**: GitOps deployment management
- **Observability**: Prometheus and Grafana for monitoring

### Phase 2: Microservices Development
- **Data Processor**: Processes incoming astronomical data
- **API Gateway**: RESTful API for data access
- **Notification Service**: Alerts for significant astronomical events

### Phase 3: Advanced Analytics
- **Machine Learning Pipeline**: Anomaly detection and classification
- **Real-time Dashboards**: Interactive data visualization
- **Data Export**: APIs for external data access

## Architecture

The platform uses:
- **Terragrunt**: For managing Terraform configurations across environments
- **Kubernetes (GKE)**: Container orchestration
- **ArgoCD**: Continuous deployment
- **Pub/Sub**: Message queuing
- **BigQuery**: Data warehousing
- **Cloud Storage**: Object storage
- **Prometheus/Grafana**: Monitoring and visualization

## Getting Started

1. Clone the repository
2. Set up GCP project and enable required APIs
3. Configure Workload Identity for GitHub Actions
4. Deploy infrastructure using Terragrunt
5. Deploy microservices via ArgoCD

## Development

- Use `environments/dev` for development deployments
- Use `environments/prod` for production
- All infrastructure changes should go through PR review
- Microservices are deployed via ArgoCD applications

## Contributing

Please read CONTRIBUTING.md for details on our code of conduct and the process for submitting pull requests.
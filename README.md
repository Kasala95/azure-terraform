# Azure Web Application Infrastructure

This repository contains the Terraform code for deploying a secure and scalable infrastructure for a web application on Azure. The infrastructure is designed to support multiple environments, such as `cde` and `prod`, and is built with a modular approach to promote reusability and maintainability.

## Architecture

The infrastructure is composed of the following components:

- **Azure App Service:** A PaaS offering for hosting the frontend and backend services of the web application. App Service provides automatic scaling, managed infrastructure, and integrated CI/CD capabilities.
- **Azure SQL Database:** A fully managed, scalable, and secure relational database for the application's data.
- **Azure Blob Storage:** A cost-effective, scalable, and durable object storage for serving static assets.
- **Azure Virtual Network:** A private network for the application's resources, with subnets for the frontend, backend, database, and private endpoints.
- **Azure Private Endpoints:** A security feature for connecting to Azure PaaS services over a private IP address, eliminating public internet exposure.
- **Azure Managed Identities:** A feature for providing Azure resources with an automatically managed identity in Azure Active Directory, which can be used to authenticate to any service that supports Azure AD authentication.

## Setup Instructions

To deploy the infrastructure, you will need to have the following prerequisites installed:

- Azure CLI
- Terraform

1. **Clone the repository:**

   ```bash
   git clone <repository-url>
   ```

2. **Log in to Azure:**

   ```bash
   az login
   ```

3. **Initialize Terraform:**

   ```bash
   terraform init
   ```

4. **Select the environment to deploy:**

   ```bash
   terraform workspace select <environment>
   ```

5. **Apply the Terraform configuration:**

   ```bash
   terraform apply -var-file="environments/<environment>/<environment>.tfvars"
   ```

## Design Decisions

- **Modular Approach:** The infrastructure is divided into modules, each responsible for a specific component, such as the network, App Service, or database. This approach promotes reusability, maintainability, and collaboration.
- **Multi-Environment Support:** The infrastructure is designed to support multiple environments, with environment-specific configurations stored in separate `.tfvars` files. This allows for easy management of the differences between environments.
- **Security:** The infrastructure is designed with security in mind, with features such as private endpoints, managed identities, and network security groups. This helps to protect the application and its data from unauthorized access.
- **PaaS Offerings:** The infrastructure leverages Azure's PaaS offerings, such as App Service and SQL Database, to reduce the operational overhead for the development teams.

## Issues and Questions

- **Database Authentication:** To ensure a secure connection to the database, the backend application uses its Managed Identity to authenticate with the Azure SQL Server. After deployment, a database user must be created for the Managed Identity and granted the necessary permissions.

  **Post-Deployment Steps:**

  1. **Connect to the SQL database** using an Azure AD admin account.
  2. **Create a user for the backend application's Managed Identity:**
     ```sql
     CREATE USER [your-backend-app-name] FROM EXTERNAL PROVIDER;
     ```
  3. **Grant the necessary permissions:**
     ```sql
     ALTER ROLE db_datareader ADD MEMBER [your-backend-app-name];
     ALTER ROLE db_datawriter ADD MEMBER [your-backend-app-name];
     ```
- **Network Security Groups:** The network security groups are currently configured with basic rules. In a real-world scenario, the rules would need to be more restrictive and tailored to the specific needs of the application.
- **Monitoring and Logging:** The infrastructure does not include any monitoring or logging capabilities. In a production environment, it would be important to have a robust monitoring and logging solution in place to ensure the health and performance of the application.

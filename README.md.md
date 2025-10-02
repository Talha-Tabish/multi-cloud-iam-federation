Multi-Cloud IAM Federation with Azure AD and AWS

Enterprise-grade identity federation demonstrating SAML SSO, Infrastructure-as-Code, and cross-cloud authentication.

Built by: Muhammad Tabish

Date: October 2025

Tech Stack: AWS Organizations, AWS IAM, Azure AD (Entra ID), Terraform, SAML 2.0



Project Overview

This project implements federated identity management across Azure AD and AWS, enabling single sign-on (SSO) and centralized identity governance. Users authenticate once to Azure AD and gain seamless access to AWS resources without separate credentials.

Key Achievement: Configured SAML 2.0 federation between Azure AD (identity provider) and AWS (service provider), with infrastructure managed as code using Terraform.



Architecture

Multi-Account AWS Structure

AWS Organization (Management Account: 602569699012)

├── MyCompany-Dev (434247561739)

├── MyCompany-Staging (653847277766)

└── MyCompany-Production (598250965216)

Identity Federation Flow

Azure AD (Identity Provider)

&nbsp;   ↓ \[User Authentication]

&nbsp;   ↓ \[SAML Assertion]

AWS IAM (Service Provider)

&nbsp;   ↓ \[Role Assumption]

AWS Console/Resources Access

IAM Roles with RBAC



DeveloperRole-S3ReadOnly: Limited access for developers (read-only S3 permissions)

AdminRole-FullAccess: Full administrative access for operations team





Technical Implementation

1\. AWS Organizations Setup

Created multi-account structure following AWS best practices:



Centralized billing and governance through management account

Isolated environments (Dev/Staging/Production) for blast radius containment

Cross-account access patterns using IAM roles

Compliance boundary enforcement through organizational policies



2\. IAM Roles with Federated Trust

Configured IAM roles accepting SAML assertions from Azure AD:



Trust policy specifying Azure AD as federated principal

Least privilege implementation (DeveloperRole has read-only S3, not full admin)

Conditional access requiring valid SAML audience

Role-based access control (RBAC) enabling permission management by job function



Trust Policy Example:

json{

&nbsp; "Version": "2012-10-17",

&nbsp; "Statement": \[{

&nbsp;   "Effect": "Allow",

&nbsp;   "Principal": {

&nbsp;     "Federated": "arn:aws:iam::602569699012:saml-provider/AzureAD"

&nbsp;   },

&nbsp;   "Action": "sts:AssumeRoleWithSAML",

&nbsp;   "Condition": {

&nbsp;     "StringEquals": {

&nbsp;       "SAML:aud": "https://signin.aws.amazon.com/saml"

&nbsp;     }

&nbsp;   }

&nbsp; }]

}

3\. Azure AD (Entra ID) Configuration

Established identity provider for enterprise SSO:



* Created Azure AD tenant (talhatabish187gmail.onmicrosoft.com)
* Configured AWS as enterprise application with SAML SSO
* Created test users representing different organizational roles
* Configured SAML assertions with user attributes and role claims
* Established metadata exchange between Azure AD and AWS



4\. SAML 2.0 Federation

Implemented industry-standard authentication protocol:



* Azure AD issues SAML assertions containing user identity and attributes
* AWS validates assertion signature using Azure AD metadata
* Trust established through metadata exchange (Entity ID, Assertion Consumer Service URL)
* Secure token-based authentication without exposing passwords to AWS



SAML Flow:



* User requests AWS access
* AWS redirects to Azure AD for authentication
* User authenticates with corporate credentials
* Azure AD issues signed SAML assertion
* AWS validates assertion and grants role-based access



5\. Infrastructure as Code with Terraform

Automated IAM resource provisioning using Terraform:



* Declarative configuration defining IAM roles, policies, and SAML provider
* Version-controlled infrastructure enabling team collaboration
* Repeatable deployments across multiple AWS accounts
* Disaster recovery capability through code-based reconstruction



Terraform Resources Created:



* 2 IAM roles (DeveloperRole, AdminRole)
* 2 managed policy attachments (S3ReadOnly, AdministratorAccess)
* SAML identity provider configuration
* Role trust policies with federated principals





Technical Skills Demonstrated

Identity \& Access Management



* Multi-account AWS architecture and Organizations
* IAM roles, policies, and trust relationships
* Role-based access control (RBAC) implementation
* Least privilege security principle
* Cross-account access patterns
* Federated identity management



Authentication \& Authorization



* SAML 2.0 protocol configuration
* Single sign-on (SSO) implementation
* Identity provider (IdP) and service provider (SP) setup
* Trust relationship establishment through metadata exchange
* Conditional access policies
* Claims and attribute mapping



Cloud Platforms



* AWS IAM, Organizations, and Console
* Azure Active Directory (Entra ID)
* Multi-cloud identity integration
* Enterprise application configuration
* Cloud security best practices



Infrastructure as Code



* Terraform configuration and state management
* AWS provider implementation
* Resource dependency management
* Declarative infrastructure definition
* Version-controlled deployments



Security \& Compliance



* Zero Trust principles (verify explicitly, least privilege)
* Secure credential management (no hardcoded secrets)
* Audit logging and compliance reporting
* Separation of duties enforcement
* Multi-factor authentication support





Setup Instructions

Prerequisites



* AWS account with Organizations enabled
* Azure subscription with Entra ID
* Terraform 1.9+ installed
* AWS CLI configured with admin credentials



1\. AWS Organizations Setup

bash# AWS Console: Enable Organizations

\# Create child accounts for Dev, Staging, Production

\# Configure organizational policies and SCPs

2\. Azure AD Configuration

bash# Azure Portal: Navigate to Entra ID

\# Create enterprise application for AWS IAM Identity Center

\# Configure SAML single sign-on

\# Download federation metadata XML

\# Create test users in Azure AD

3\. AWS SAML Provider Setup

bash# AWS Console: IAM → Identity providers

\# Create SAML provider named "AzureAD"

\# Upload Azure AD federation metadata XML

\# Configure IAM roles to trust SAML provider

4\. Terraform Deployment

bash# Initialize Terraform

terraform init



\# Review planned changes

terraform plan



\# Apply infrastructure

terraform apply



\# Verify resources created

aws iam list-roles | grep Terraform

5\. Test Federation

bash# Navigate to Azure AD My Apps portal

\# Sign in as test user

\# Click AWS IAM Identity Center tile

\# Verify redirect to AWS Console with appropriate role



Security Considerations



Credential Management



* AWS Access Keys: Stored as environment variables, never in code
* Terraform State: Contains sensitive data, should be stored in encrypted backend (S3 with encryption)
* SAML Certificates: Auto-rotated by Azure AD, monitor expiration
* IAM Roles: Use temporary credentials, no long-lived access keys



Production Enhancements



* Enable MFA for all Azure AD users
* Implement conditional access policies based on location, device compliance
* Configure session duration limits for assumed roles
* Enable CloudTrail logging for all IAM activity
* Use AWS Organizations Service Control Policies (SCPs) for guardrails
* Implement least privilege reviews quarterly
* Enable AWS Config for compliance monitoring



Compliance Alignment



* SOX: Audit trail of all access, quarterly certification campaigns
* HIPAA: Protected health information access controls, detailed logging
* PCI-DSS: Restricted privileged access, MFA enforcement
* NIST 800-53: Federated identity management, least privilege implementation





Real-World Applications

Enterprise Identity Management

This architecture pattern applies to organizations needing:



Centralized authentication: Single corporate identity across all cloud platforms

Onboarding automation: New employees automatically gain appropriate AWS access

Offboarding enforcement: Terminating Azure AD account immediately revokes all AWS access

Role changes: Department transfers trigger automatic permission updates

Access governance: Quarterly certification campaigns for SOX/HIPAA compliance



Multi-Cloud Strategy

Organizations with hybrid cloud deployments benefit from:



* Consistent identity across AWS, Azure, and SaaS applications
* Reduced password sprawl (one credential set for all systems)
* Centralized MFA enforcement
* Unified audit trail for security investigations
* Cross-cloud cost allocation through organizational billing







Project Learnings

What Went Well



* SAML handshake successfully established between Azure AD and AWS
* Terraform automation reduced IAM role creation from manual clicks to code
* Multi-account structure demonstrates enterprise-scale thinking
* Documentation provides clear explanation of architecture decisions



Challenges Encountered



* Azure AD Free Tier Limitations: Cannot create custom app roles without Premium P1/P2, limiting granular role assignment from Azure side
* SAML Attribute Mapping: Required specific claim configuration for AWS role assumption
* Terraform Credential Management: Needed AWS access keys configured as environment variables
* Windows PATH Configuration: Initial Terraform installation required manual PATH updates



Production Improvements



If deploying this architecture in a real enterprise environment:



* Upgrade to Azure AD Premium for custom app roles and conditional access
* Implement Terraform remote state in S3 with DynamoDB locking
* Configure AWS CloudTrail and AWS Config for compliance monitoring
* Enable AWS Organizations SCPs for guardrail enforcement
* Set up automated IAM Access Analyzer for permission reviews
* Implement break-glass procedures for emergency access
* Configure VPC endpoints for private API access
* Enable AWS Security Hub for security posture management





Technical Stack



Cloud Platforms:



* AWS Organizations, IAM, Console
* Azure Active Directory (Entra ID)



Infrastructure Tools:



* Terraform 1.9.8
* AWS CLI
* Git for version control



Protocols \& Standards:



* SAML 2.0 for federation
* OAuth 2.0 (understanding, not implemented in this project)
* JSON for policy documents
* HCL (HashiCorp Configuration Language) for Terraform



Security Concepts:



* Role-Based Access Control (RBAC)
* Least Privilege Principle
* Zero Trust Architecture
* Federated Identity Management
* Infrastructure as Code





Future Enhancements

Phase 2 - Advanced Features



* Implement just-in-time (JIT) access for temporary privilege elevation
* Configure automated access certifications quarterly
* Add AWS SSO (Identity Center) for enhanced management
* Implement SCP policies for organization-wide guardrails
* Create automated user provisioning from HR system



Phase 3 - Multi-Cloud Expansion



* Extend federation to Google Cloud Platform (GCP)
* Implement cross-cloud permission analytics
* Build unified dashboard for access across all clouds
* Automate cost allocation by identity



Phase 4 - Security Hardening



* Enable AWS CloudTrail Insights for anomaly detection
* Implement AWS Access Analyzer automated findings
* Configure AWS Config compliance rules
* Build SIEM integration for security monitoring
* Implement automated remediation for non-compliant resources





Contact

Muhammad Talha Tabish

GitHub: @Talha-Tabish

Email: Talhatabish187@gmail.com

LinkedIn: \[Connect with me]



License

This project is created for educational and portfolio demonstration purposes.



Note: This is a learning project demonstrating IAM federation concepts. Production deployments require additional security controls, monitoring, compliance measures, and enterprise governance appropriate to organizational requirements.


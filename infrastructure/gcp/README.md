# GCP infrastructure

The GCP infrastructure is defined as reusable Terraform modules. Environment
parameters are stored separately in `params/dev` and `params/prod`.

```text
gcp/
├── modules/
│   ├── artifact-registry/
│   ├── cloud-run/
│   ├── cloud-sql/
│   ├── compute-engine/
│   └── network/
└── params/
    ├── dev/
    └── prod/
```

Before applying:

1. Authenticate with Google Cloud and select the target project.
2. Copy the desired `params/*/terraform.tfvars.example` to `terraform.tfvars`,
   then replace the project ID and image values.
3. Restrict `compute_frontend_source_ranges` to trusted CIDRs for development.
4. Build and push the two images to Artifact Registry.
5. Run `terraform init`.
6. Run `terraform plan -var-file=params/dev/terraform.tfvars`.
7. Apply with the same `-var-file` once the plan is approved.

Jenkins infrastructure deployments use `jenkins/gcp/Jenkinsfile`. Configure a
Jenkins **Secret File** credential containing a GCP service-account JSON key
and an existing GCS bucket for remote Terraform state. The pipeline stores state
under `<prefix>/<environment>` and requires manual approval before applying.

Development uses a single-zone database and scale-to-zero Cloud Run services.
Production uses a regional Cloud SQL instance and minimum Cloud Run instances.

Terraform generates the database password and stores it in Secret Manager. Do
not add a real `terraform.tfvars` or local Terraform state to Git.

The Compute Engine VM uses Debian 12 and installs Docker, the Docker Compose
plugin, and Git during startup. Port 8080 is public according to the configured
CIDR list. SSH access is not opened by this module; use GCP IAP/console SSH or
add a deliberately restricted SSH rule.

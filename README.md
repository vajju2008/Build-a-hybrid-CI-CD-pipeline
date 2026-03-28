# Build-a-hybrid-CI-CD-pipeline
ArtifactFlow is a hybrid CI/CD pipeline designed to demonstrate the principle of Separation of Concerns in enterprise DevOps. Instead of deploying raw code directly, the pipeline packages application builds into versioned artifacts and securely stores them in a cloud registry for deployment. 1. Local Packaging (Ansible) 2.Local Packaging (Ansible)


🔹 Key Features
Local Packaging (Ansible):
Ansible is being used as a light data prep tool.

Compresses the frontend build directory (./artifact-publisher/build) into a gzipped tarball (./release.tar.gz).

Executes completely on localhost without the need for SSH configuration.

Cloud Provisioning (Terraform):
Creates an AWS S3 Bucket named company-artifact-registry.

Uploads the prepared artifact (./release.tar.gz) into the S3 Bucket.

Uses a local AWS emulator (Moto) to test safely without AWS costs.

Execution Workflow:
ansible-playbook package.yml → Compress build.

./terraform init → Initialize Terraform.

./terraform apply -auto-approve → Provision Bucket + Upload artifact.

🔹 Purpose
This project demonstrates a contemporary approach to DevOps Pipelines by dividing work into separate concerns:
Ansible is responsible for local build preparation.
Terraform is responsible for cloud infrastructure and deployment.
This demonstrates a modern approach to building a DevOps Pipeline by dividing work into separate concerns.

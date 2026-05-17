Idempotency

If the workflow is triggered multiple times for the same tenant, Terraform compares the current state with the desired state and does not recreate existing databases or users. Similarly, kubectl apply reconciles Kubernetes resources instead of creating duplicates. This makes the workflow safe to re-run.

Scaling to Multiple Tenants

To support onboarding for 50 or more tenants, the workflow can dynamically iterate through tenants.yaml using a matrix strategy in GitHub Actions. Since the Terraform module and Kubernetes manifests are reusable and parameterized, new tenants can be onboarded simply by adding a new YAML entry.
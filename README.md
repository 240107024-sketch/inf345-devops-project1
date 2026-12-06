# INF 345 Notes API

A small HTTP Notes API created for the INF 345 Fundamentals of DevOps course.

## What it does

This project is a small HTTP service written in Java.

Available endpoints:

- `GET /` - returns a greeting
- `GET /healthz` - returns `OK` for health checks
- `GET /notes` - returns a hard-coded list of notes

## Run

Start the service with:

```bash
./scripts/run.sh
```

## Port

The service uses the `PORT` environment variable.

If `PORT` is not set, the default port is `8080`.

Example with a custom port:

```bash
PORT=5000 ./scripts/run.sh
```

Then the service is available at:

```text
http://localhost:5000
```

## Test

Run all automated tests with:

```bash
./scripts/test.sh
```

The test script checks the `/`, `/healthz`, and `/notes` endpoints.

A successful run prints:

```text
TESTS: 3/3
```

## Course

INF 345 - Fundamentals of DevOps

## Rollback

Argo CD deploys the `k8s/` folder from the `main` branch and automatically restores the Git state after changes in the cluster. To roll back a deployment, revert the image change in Git:

```bash
git log --oneline -- k8s/deployment.yaml
git revert <image-bump-commit>
git push origin main
```

For a merge commit, use `git revert -m 1 <merge-commit>`. Argo CD then syncs the previous image. A manual `kubectl rollout undo` is superseded by Argo CD self-healing.

## Week 11: infrastructure as code (M6)

`infra/` runs this Notes API's public, full-SHA-tagged M3 image with Terraform.
It describes a Docker image, network and container. The container receives
`PORT=8080`; Terraform publishes port 8080 and prints the `/healthz` URL.

With Docker and Terraform installed, run from the repository root:

```bash
cd infra
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
curl "$(terraform output -raw healthz_url)"
terraform destroy
```

Commit `infra/.terraform.lock.hcl` to pin the provider and checksums. Never
commit Terraform state (`*.tfstate`) or downloaded providers (`.terraform/`):
state can contain IDs and credentials. The Terraform workflow checks formatting,
initialization, validation and planning on GitHub; on a pull request it also
applies the service on a temporary runner, calls `/healthz`, and destroys it.

`ansible/site.yml` prepares a local configuration and is idempotent. Run it
twice to see `changed=0` on the second pass:

```bash
ansible-playbook -i ansible/inventory.ini ansible/site.yml --syntax-check
ansible-playbook -i ansible/inventory.ini ansible/site.yml
ansible-playbook -i ansible/inventory.ini ansible/site.yml
ansible-playbook -i ansible/inventory.ini ansible/site.yml --check --diff -e app_port=9090
```

The Ansible workflow checks the two real runs automatically. The official M6
infrastructure checker is `check_iac.py` from the
[Week 11 lab](https://github.com/inf345/inf345-week11-lab); run it with
`--path . --tool terraform` from this repository's root.

# AWS deployment

Terraform creates one `m7i-flex.large` in Frankfurt. Minikube deploys the existing
Helm charts at version `1.0.1`. SSH `22` and frontend NodePort `30080` are
restricted to your current public IPv4 `/32`.

## Provision

From this directory, create an SSH key and set your IP in the ignored
`terraform.tfvars`:

```powershell
New-Item -ItemType Directory -Force .ssh
ssh-keygen -t ed25519 -N '' -f .ssh/tasklist-ec2 -C onpk-tasklist
$clientCidr = (Invoke-RestMethod https://checkip.amazonaws.com).Trim() + '/32'
@"
aws_region = "eu-central-1"
client_cidr = "$clientCidr"
"@ | Set-Content -Encoding ascii terraform.tfvars
```

For an AWS CLI `aws login` session, export its temporary credentials to
PowerShell without printing or saving them:

```powershell
$session = aws configure export-credentials --format process | ConvertFrom-Json
$env:AWS_ACCESS_KEY_ID = $session.AccessKeyId
$env:AWS_SECRET_ACCESS_KEY = $session.SecretAccessKey
$env:AWS_SESSION_TOKEN = $session.SessionToken
$env:AWS_DEFAULT_REGION = "eu-central-1"
```

Review the Terraform plan before applying:

```powershell
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=onpk.tfplan
terraform show onpk.tfplan
terraform apply onpk.tfplan
```

Bootstrap installs Docker, Minikube, `kubectl`, Helm, and Git, then deploys
MongoDB, backend, and frontend. Open `terraform output -raw frontend_url`.
Over SSH, check `kubectl get pods -n tasklist`, `helm list -n tasklist`, and:

```sh
curl http://127.0.0.1:30080/version
curl http://127.0.0.1:30080/api/info
```

Both responses should report `1.0.1`; `/api/info` should show
`databaseConnected: true`. When finished, run `terraform destroy`.

Terraform state, plans, tfvars, and the private SSH key are ignored by Git;
`.terraform.lock.hcl` is versioned.


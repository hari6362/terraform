# Terraform Folders Brush-up

Based on Harish's GitHub repo: hari6362/terraform
Date: 30 December 2026

- **01-ec2** — Create one EC2 + security group with hard-coded values. Basic resource creation.
- **02-variables** — Same EC2, but values come from `variables.tf`. Change input without editing main code; reuse for dev/prod.
- **03-conditions** — Use condition (`? :`) to decide values, e.g. prod = bigger instance, dev = smaller. Logic inside Terraform.
- **04-count-loops** — Create multiple resources with `count` / loops. One block → many EC2s, e.g. roboshop components.
- **05-functions** — Use built-in functions like `merge()`, `lookup()` for tags/names, plus `outputs.tf` and Route 53 (`r53.tf`) records. Cleaner, reusable code.
- **07-dyn** — Dynamic blocks: generate repeated nested blocks, e.g. many security group ingress rules from a list. Less copy-paste.
- **08-datasources** — Read existing AWS info with `data.tf`, e.g. latest AMI or existing VPC, instead of hard-coding IDs.
- **09-state** — Remote state in S3 + locking. Team-safe state, prevents two people applying at the same time.
- **10.locals** — `locals.tf` for calculated/reused values inside the project. Variables = input from outside, locals = fixed internal values.
- **11-provisionars** — Provisioners run commands after EC2 creation, e.g. `remote-exec` / `local-exec`, and generate Ansible `inventory.ini`. Use sparingly in real projects.
- **17-11** — Practice folder with variables + EC2, likely a class-date revision. Same concepts, extra practice.

Note: Folder **06** is missing in the repo — that topic folder is not pushed yet.

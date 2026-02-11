Production-Grade Multi-Environment DevOps & SRE Platform on AWS EKS

Purpose

Build a reusable internal platform that supports safe deployments, observability, failure recovery, and controlled cost for production Kubernetes workloads on AWS EKS.

Goals

- Single EKS cluster (managed control plane)
- Terraform (modular, environment-aware)
- Helm for all k8s installs
- GitHub Actions CI/CD
- Prometheus + Grafana self-hosted monitoring
- Istio (minimal) service mesh
- Cost guardrails: target $40–60/month when used sensiblyx
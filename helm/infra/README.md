Helm infra charts

Install order recommendations:

1. `helm repo add prometheus-community https://prometheus-community.github.io/helm-charts`
2. `helm repo add grafana https://grafana.github.io/helm-charts`
3. `helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx`
4. `helm repo add eks https://aws.github.io/eks-charts`
5. Install Prometheus (kube-prometheus-stack) first, then Grafana, then metrics-server, then ingress or AWS LB controller.

Example install (dev):

```bash
helm install prometheus ./helm/infra/prometheus --namespace monitoring --create-namespace
helm dependency update helm/infra/prometheus
helm install grafana ./helm/infra/grafana --namespace monitoring
helm install metrics-server ./helm/infra/metrics-server --namespace kube-system
helm install ingress-nginx ./helm/infra/nginx-ingress --namespace ingress-nginx --create-namespace
# For AWS LB controller, create IRSA service account and then:
helm install aws-lb-controller ./helm/infra/aws-load-balancer-controller --namespace kube-system
```

Dashboards

- Grafana dashboards are in `helm/infra/grafana/dashboards/` and should be committed to Git.

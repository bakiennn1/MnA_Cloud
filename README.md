# MnA Cloud

Project buat manajemen dan alerting server cloud: infrastruktur AWS di-provision pakai Terraform, terus server-nya dimonitor pakai Prometheus dan dashboard-nya pakai Grafana.

## Tech Stack

- Terraform
- Moto server (mock AWS buat lokal)
- Prometheus
- Grafana

## Struktur

```
.
├── app/
├── deploy/
├── infra/
└── monitoring/
    ├── grafana/
    └── prometheus/
```

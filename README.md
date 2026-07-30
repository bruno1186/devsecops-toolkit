# devsecops-toolkit

Conjunto de referencias e exemplos praticos de **DevSecOps**: seguranca integrada ao ciclo de desenvolvimento, do commit ao runtime. Pensado para acelerar a maturidade de seguranca de times de engenharia.

## O que tem aqui

- **CI/CD com security gates**: pipeline de exemplo (GitHub Actions) com lint, testes, SAST, SCA, scan de secrets e scan de imagem.
- **IaC (Terraform)**: modulo de exemplo com boas praticas e state remoto.
- **Policy as Code (OPA/Rego)**: politica que bloqueia recursos inseguros.
- **Container hardening**: Dockerfile seguro (usuario nao-root, imagem minima).
- **Pre-commit**: hooks para detectar secrets e problemas antes do push.

## Estrutura

```
devsecops-toolkit/
  .github/workflows/    # pipelines CI/CD com security gates
  terraform/            # IaC de exemplo
  policies/             # Policy as Code (OPA/Rego)
  docker/               # Dockerfile endurecido
  .pre-commit-config.yaml
```

## Pilares de DevSecOps cobertos

1. **Shift-left security**: verificacoes de seguranca cedo no pipeline.
2. **SAST** (Static Application Security Testing) - analise do codigo-fonte.
3. **SCA** (Software Composition Analysis) - vulnerabilidades em dependencias.
4. **Secret scanning** - evita credenciais vazadas no repositorio.
5. **Container/Image scanning** - CVEs em imagens.
6. **IaC scanning** - misconfigurations em infraestrutura.
7. **Policy as Code** - guardrails automatizados.

## Ferramentas de referencia

Trivy (imagem/IaC/SCA), Semgrep (SAST), Gitleaks (secrets), Checkov (IaC), OPA/Conftest (policy), Terraform.

> Estes sao exemplos de referencia. Adapte thresholds, credenciais e providers ao seu ambiente antes de usar em producao.

## Licenca

MIT
# devsecops-toolkit
Toolkit de DevSecOps: pipelines CI/CD com security gates, IaC com Terraform, scanners SAST/SCA/secret, políticas OPA e hardening de containers.


## Sobre a publicacao

Este projeto foi construido e publicado como referencia de arquitetura para a comunidade, refletindo padroes e decisoes tecnicas aplicados na pratica profissional (sem reproduzir codigo ou dados de projetos proprietarios).

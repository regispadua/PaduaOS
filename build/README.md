# Build do PaduaOS 2.3.1 BETA

Scripts e configurações usados para gerar a ISO, sobre o [live-build do Kali](https://gitlab.com/kalilinux/build-scripts/live-build-config).

| Pasta | Conteúdo |
|---|---|
| `kali-overlay` | Ajustes da distribuição: hooks, serviços, atalhos, instalador e kit LGPD |
| `brand/generated` | Imagens da identidade visual |
| `scripts` | Preparar o projeto, aplicar os ajustes e gerar a ISO |

## Roteiro de referência

Em um Debian ou Kali (usamos Ubuntu no WSL), como root, com o live-build do Kali instalado:

```bash
git clone https://gitlab.com/kalilinux/build-scripts/live-build-config.git /opt/kali-live
export KALI_KEYRING=/caminho/para/kali-archive-keyring.gpg
bash scripts/30_prepare_kali_project.sh
bash scripts/50_install_overlays.sh
bash scripts/31_build_kali.sh
```

A ISO sai em `~/paduaos-kali-build/output` (mude a pasta com `PADUAOS_DIR`).

## Versões

Os ambientes Python de IA e visão incluídos na ISO têm versões fixadas; os pacotes do Kali vêm na versão mais recente do repositório no momento da geração.

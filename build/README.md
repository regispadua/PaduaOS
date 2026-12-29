# Build do PaduaOS 2.2 BETA

Scripts e configurações usados para gerar a ISO, sobre o [live-build do Kali](https://gitlab.com/kalilinux/build-scripts/live-build-config).

| Pasta | Conteúdo |
|---|---|
| `kali-overlay` | Ajustes da distribuição: hooks, serviços, atalhos, instalador e kit LGPD |
| `brand/generated` | Imagens da identidade visual |
| `scripts` | Preparar o projeto, aplicar os ajustes e gerar a ISO |

## Como gerar

Em um Debian ou Kali (usamos Ubuntu no WSL), como root, com o live-build do Kali instalado:

```bash
git clone https://gitlab.com/kalilinux/build-scripts/live-build-config.git /opt/kali-live
export KALI_KEYRING=/caminho/para/kali-archive-keyring.gpg
bash scripts/30_prepare_kali_project.sh
bash scripts/50_install_overlays.sh
bash scripts/31_build_kali.sh
```

A ISO sai em `~/paduaos-kali-build/output` (mude a pasta com `PADUAOS_DIR`).

## Limitações

- Os caminhos foram generalizados para publicação, e este roteiro **ainda não foi testado a partir de um ambiente limpo**.
- Os ambientes Python de IA e visão têm versões fixadas; pacotes do Kali e outros componentes vêm na versão mais recente. Uma nova geração **não será idêntica** à ISO publicada.

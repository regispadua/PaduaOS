<p align="center">
  <img src="assets/logo.png" width="180" alt="Logo PaduaOS">
</p>

<h1 align="center">PaduaOS IA &amp; Security</h1>

<p align="center"><b>IA local e cibersegurança no mesmo sistema, pronto para ligar e usar.</b></p>

<p align="center">
  <img alt="Base" src="https://img.shields.io/badge/base-Kali%20Rolling-1f6feb">
  <img alt="Desktop" src="https://img.shields.io/badge/desktop-KDE%20Plasma%206.7-00b4d8">
  <img alt="Arquitetura" src="https://img.shields.io/badge/arch-amd64-444">
  <img alt="Status" src="https://img.shields.io/badge/status-prot%C3%B3tipo-orange">
</p>

![PaduaOS](assets/banner.jpg)

## Por que conferir

- **IA que roda na sua máquina:** Ollama e Open WebUI já instalados, com acesso apenas local (`127.0.0.1`).
- **Assistente no desktop:** OpenBot a um clique.
- **Arsenal de segurança:** metapacotes oficiais de ferramentas do Kali.
- **Live ou instalado:** experimente sem instalar; instale com o assistente gráfico.

```mermaid
flowchart LR
  U[Você] --> D[KDE Plasma]
  D --> B[OpenBot]
  D --> W[Open WebUI 0.14.3]
  W --> O[Ollama]
  D --> S[Ferramentas de segurança]
```

## Inteligência artificial

| Software | Para que serve |
|---|---|
| [Ollama](https://ollama.com) | Executa modelos de linguagem localmente |
| [Open WebUI](https://openwebui.com) 0.14.3 | Chat no navegador para os modelos locais |
| [OpenBot](https://openbot.run) | Assistente e agentes no desktop |
| Python 3.12 + uv | Ambiente isolado do Open WebUI |
| Configurar IA da PaduaOS | Atalho de configuração inicial |

> Os modelos não vêm na ISO. Baixe-os depois de instalar (requer internet e espaço em disco).

## Visão computacional (YOLO)

| Software | Para que serve |
|---|---|
| Ultralytics YOLO + PyTorch (CPU) | Detecção de objetos: treinar e testar |
| OpenCV e Supervision | Processamento de imagem e vídeo |
| librosa, sounddevice, faster-whisper | Captura, análise e transcrição de áudio |
| JupyterLab, ONNX Runtime | Experimentos e exportação de modelos |
| guvcview, VLC, Audacity, FFmpeg | Câmera, reprodução e edição |
| PyTorch CUDA + driver NVIDIA | Cenário com placa de vídeo, já instalado |
| btop | Monitor de CPU, memória e processos |
| Anonimizar vídeo e kit LGPD | Desfoca pessoas e traz modelos de base legal |

## Cibersegurança

| Área | Exemplos incluídos |
|---|---|
| Reconhecimento | Nmap, theHarvester, Recon-ng, Amass, Maltego |
| Web | Burp Suite, ZAP, sqlmap, Nikto, ffuf, Feroxbuster, Nuclei, WPScan |
| Exploração | Metasploit, BeEF, SET |
| Pós-exploração | NetExec, Evil-WinRM, Impacket, Mimikatz, PowerShell Empire |
| Senhas | John the Ripper, Hashcat, Hydra |
| Redes e Wi-Fi | Wireshark, Aircrack-ng, Kismet, Bettercap, Ettercap, Responder |
| Forense e engenharia reversa | Autopsy, Sleuth Kit, Binwalk, Radare2 |
| Vulnerabilidades e auditoria | GVM/OpenVAS, Lynis |

Também inclui os conjuntos de ferramentas para Bluetooth, RFID, SDR, GPU e relatórios.

## Base do sistema

Kali Linux Rolling · Linux 7.3.7 · KDE Plasma 6.7.4 · Firefox ESR 153 · instalador Calamares

## Requisitos sugeridos

| Item | Mínimo | Recomendado |
|---|---|---|
| Memória | 8 GB | 16 GB ou mais |
| Disco | 60 GB | 120 GB ou mais |
| Pendrive | 16 GB | 32 GB |
| Processador | 64 bits, 4 núcleos | 8 núcleos, GPU para IA |

## Download e instalação

A ISO é grande e é publicada **em partes** na página de [Releases](../../releases).

> Versão protótipo: o boot foi testado em máquina virtual; a instalação e o uso em placa NVIDIA ainda estão em validação.

1. Baixe todas as partes e o arquivo `SHA256SUMS`.
2. Junte as partes:
   - Windows: `cmd /c copy /b paduaos.iso.part-* paduaos.iso`
   - Linux: `cat paduaos.iso.part-* > paduaos.iso`
3. Confira a integridade: `sha256sum paduaos.iso` (Windows: `Get-FileHash paduaos.iso`).
4. Grave no pendrive ou abra em uma máquina virtual (modo UEFI).

## Uso responsável

Use as ferramentas de segurança **somente** em sistemas próprios ou com autorização formal por escrito. O uso indevido é de responsabilidade de quem o pratica.

## Créditos e licenças

PaduaOS é um projeto independente, construído sobre o [Kali Linux](https://www.kali.org) e o Debian. Não é afiliado nem endossado por OffSec, Kali Linux, Debian, Ollama, Open WebUI ou OpenBot. Cada software mantém sua própria licença e marca.

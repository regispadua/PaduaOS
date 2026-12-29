<p align="center">
  <img src="assets/logo.png" width="180" alt="Logo PaduaOS">
</p>

<h1 align="center">PaduaOS IA &amp; Security</h1>

<p align="center"><b>IA local e cibersegurança no mesmo sistema, pronto para ligar e usar.</b></p>

<p align="center">
  <img alt="Base" src="https://img.shields.io/badge/base-Kali%20Rolling-1f6feb">
  <img alt="Desktop" src="https://img.shields.io/badge/desktop-KDE%20Plasma%206.7-00b4d8">
  <img alt="Arquitetura" src="https://img.shields.io/badge/arch-amd64-444">
  <img alt="Status" src="https://img.shields.io/badge/vers%C3%A3o%202.1-em%20prepara%C3%A7%C3%A3o-orange">
</p>

![PaduaOS](assets/banner.jpg)

> **Versão 2.1 em preparação.** O download volta depois que a instalação for testada até o fim.

## Veja o sistema

![Área de trabalho do PaduaOS](assets/telas/area-de-trabalho.jpg)

| Inicialização | Instalador gráfico |
|---|---|
| ![Tela de inicialização](assets/telas/inicializacao.jpg) | ![Assistente de instalação](assets/telas/instalador.jpg) |

<sub>Capturas da versão 2.0 em máquina virtual. A 2.1 pode ter diferenças.</sub>

## Por que conferir

- **IA que roda na sua máquina:** Ollama e Open WebUI já instalados, com acesso apenas local (`127.0.0.1`).
- **Assistente no desktop:** OpenBot a um clique.
- **Arsenal de segurança:** o conjunto padrão de ferramentas do Kali.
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
| Driver NVIDIA | Incluído na imagem |
| PyTorch CUDA | Para usar a placa de vídeo, baixado sob demanda (requer internet) |
| btop | Monitor de CPU, memória e processos |
| Anonimizar vídeo e kit LGPD | Desfoca pessoas e traz modelos de base legal |

## Cibersegurança

| Área | Exemplos incluídos |
|---|---|
| Reconhecimento | Nmap, theHarvester, Recon-ng, Amass |
| Web | Burp Suite, sqlmap, Nikto, ffuf, Feroxbuster, Nuclei, WPScan |
| Exploração | Metasploit, SET |
| Pós-exploração | NetExec, Evil-WinRM, Impacket, Mimikatz, PowerShell Empire |
| Senhas | John the Ripper, Hashcat, Hydra |
| Redes e Wi-Fi | Wireshark, Aircrack-ng, Kismet, Ettercap, Responder |
| Forense e engenharia reversa | Autopsy, Sleuth Kit, Binwalk, Radare2 |

Outras ferramentas do Kali podem ser instaladas depois, pelo gerenciador de pacotes.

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

> **Download temporariamente indisponível.** A ISO 2.0 foi retirada do ar porque o instalador falha antes de terminar. A versão 2.1, mais enxuta, será publicada depois que os testes forem concluídos.

### Pendrive para instalação

- **Tamanho mínimo: 16 GB** (a ISO 2.1 tem cerca de 11 GB). Recomendado: 32 GB, USB 3.0 ou superior.
- A gravação **apaga todo o pendrive**. Faça cópia do que precisar antes.
- Grave o arquivo como imagem, com uma ferramenta como [Rufus](https://rufus.ie) ou [balenaEtcher](https://etcher.balena.io), e não apenas copiando o arquivo.
- Se o computador não iniciar pelo pendrive, desative o **Secure Boot** na BIOS/UEFI.

## Uso responsável

Use as ferramentas de segurança **somente** em sistemas próprios ou com autorização formal por escrito. O uso indevido é de responsabilidade de quem o pratica.

## Créditos e licenças

PaduaOS é um projeto independente, construído sobre o [Kali Linux](https://www.kali.org) e o Debian. Não é afiliado nem endossado por OffSec, Kali Linux, Debian, Ollama, Open WebUI ou OpenBot. Cada software mantém sua própria licença e marca.

<p align="center">
  <img src="assets/logo.png" width="180" alt="Logo PaduaOS">
</p>

<h1 align="center">PaduaOS IA &amp; Security</h1>

<h3 align="center">Sua inteligência artificial. Seu laboratório de segurança. No seu computador.</h3>

<p align="center">Um Linux livre e gratuito que já vem com IA local e ferramentas de cibersegurança: ligue pelo pendrive e comece.</p>

<p align="center">
  <img alt="Preço" src="https://img.shields.io/badge/pre%C3%A7o-gratuito-16a34a">
  <img alt="Base" src="https://img.shields.io/badge/base-Kali%20Rolling-1f6feb">
  <img alt="Desktop" src="https://img.shields.io/badge/desktop-KDE%20Plasma%206.7-00b4d8">
  <img alt="Arquitetura" src="https://img.shields.io/badge/arch-amd64-444">
  <img alt="Status" src="https://img.shields.io/badge/vers%C3%A3o%202.1-dispon%C3%ADvel-brightgreen">
</p>

<p align="center"><a href="#download-e-instalação"><b>Baixar</b></a> · <a href="#veja-funcionando"><b>Ver telas</b></a> · <a href="#o-que-vem-pronto"><b>O que vem pronto</b></a></p>

![PaduaOS](assets/banner.jpg)

## Por que o PaduaOS

| 🧠 IA que é sua | 🛡️ Segurança de verdade | ⚖️ Pensado para a LGPD |
|---|---|---|
| Modelos rodando na sua máquina, com chat no navegador. Os serviços de IA só aceitam acesso local. | Nmap, Metasploit, Burp Suite, Wireshark e o conjunto padrão de ferramentas do Kali. | Modelos de aviso, consentimento e registro de tratamento, além de anonimização de vídeo. |

- **Sem montar nada:** IA e ferramentas já instaladas.
- **Experimente sem risco:** rode pelo pendrive sem alterar o disco.
- **Instalação em português:** com assistente gráfico. No nosso teste em máquina virtual, levou cerca de 12 minutos.

## Veja funcionando

![Área de trabalho do PaduaOS](assets/telas/area-de-trabalho.jpg)

| Chat com IA local (Open WebUI) | Monitor do sistema (btop) |
|---|---|
| ![Chat local](assets/telas/chat-local.jpg) | ![btop](assets/telas/monitor-btop.jpg) |

| Kit LGPD | Instalador gráfico |
|---|---|
| ![Kit LGPD](assets/telas/kit-lgpd.jpg) | ![Instalador](assets/telas/instalador.jpg) |

| Menu de inicialização | Menu de aplicativos |
|---|---|
| ![Menu de inicialização](assets/telas/menu-de-boot.jpg) | ![Menu de aplicativos](assets/telas/menu-de-aplicativos.jpg) |

<sub>Capturas feitas em máquina virtual durante o desenvolvimento.</sub>

## O que vem pronto

### Inteligência artificial

| Software | Para que serve |
|---|---|
| [Ollama](https://ollama.com) | Executa modelos de linguagem localmente |
| [Open WebUI](https://openwebui.com) 0.14.3 | Chat no navegador para os modelos locais |
| [OpenBot](https://openbot.run) | Assistente e agentes no desktop |
| Python 3.12 + uv | Ambiente isolado do Open WebUI |
| Configurar IA da PaduaOS | Atalho de configuração inicial |

> Os modelos não vêm na ISO. Baixe-os depois de instalar (requer internet e espaço em disco).

### Visão computacional (YOLO)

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

### Cibersegurança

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

### Base do sistema

Kali Linux Rolling · Linux 7.3.7 · KDE Plasma 6.7.4 · Firefox ESR 153 · instalador Calamares

## Requisitos

| Item | Mínimo | Recomendado |
|---|---|---|
| Memória | 8 GB | 16 GB ou mais |
| Disco | 60 GB | 120 GB ou mais |
| Pendrive | 16 GB | 32 GB |
| Processador | 64 bits, 4 núcleos | 8 núcleos, GPU para IA |

## Download e instalação

### [⬇ Baixar o PaduaOS 2.1 (ISO completa)](https://drive.google.com/file/d/1_8a6P4MMTW5R3jmX2cJiqRfnxG79s1dq/view?usp=sharing)

Arquivo único `paduaos-ia-security-v2.1-amd64.iso`, cerca de 10,8 GB, hospedado no Google Drive.

> O Google Drive não verifica vírus em arquivos grandes e mostra um aviso. Confirme em **Fazer download mesmo assim** e depois confira o arquivo.

**Confira o download** (Windows, PowerShell):

```powershell
Get-FileHash .\paduaos-ia-security-v2.1-amd64.iso
```

O resultado (SHA256) deve ser igual a este, em maiúsculas ou minúsculas:

```text
668160a67a1aa7494e7e13815c3b06e7bd057911464ec6ae4c3bf12b11ece0be
```

Testada em máquina virtual. Placa NVIDIA, câmera, microfone e computador físico ainda não foram testados.

1. Baixe a ISO.
2. Grave em um pendrive de no mínimo 16 GB.
3. Ligue o computador pelo pendrive e escolha experimentar ou instalar.

### Pendrive para instalação

- **Tamanho mínimo: 16 GB** (a ISO 2.1 tem cerca de 11 GB). Recomendado: 32 GB, USB 3.0 ou superior.
- A gravação **apaga todo o pendrive**. Faça cópia do que precisar antes.
- Grave o arquivo como imagem, com uma ferramenta como [Rufus](https://rufus.ie) ou [balenaEtcher](https://etcher.balena.io), e não apenas copiando o arquivo.
- Se o computador não iniciar pelo pendrive, desative o **Secure Boot** na BIOS/UEFI.

## Como a ISO é construída

Os scripts e as configurações estão na pasta [build](build).

## Uso responsável

Use as ferramentas de segurança **somente** em sistemas próprios ou com autorização formal por escrito. O uso indevido é de responsabilidade de quem o pratica.

## Créditos e licenças

PaduaOS é um projeto independente, construído sobre o [Kali Linux](https://www.kali.org) e o Debian. Não é afiliado nem endossado por OffSec, Kali Linux, Debian, Ollama, Open WebUI ou OpenBot. Cada software mantém sua própria licença e marca.

<p align="center">
  <img src="assets/logo.png" width="180" alt="Logo PaduaOS">
</p>

<h1 align="center">PaduaOS IA &amp; Security</h1>

<p align="center"><b>🧪 Versão 2.2 BETA:</b> em fase de testes. Não use em produção sem validar.</p>

<h2 align="center">A sua IA. O seu laboratório de segurança. No seu pendrive.</h2>

<p align="center"><b>Ligue o computador e comece.</b> Inteligência artificial local, visão computacional e cibersegurança em um único Linux, gratuito e em português.</p>

<p align="center"><b>🚀 Nova versão 2.2 BETA</b></p>

<p align="center">
  <a href="LICENSE"><img alt="Licença GPL-3.0" src="https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-blue"></a>
  <img alt="Preço" src="https://img.shields.io/badge/pre%C3%A7o-gratuito-16a34a">
  <img alt="Base" src="https://img.shields.io/badge/base-Kali%20Rolling-1f6feb">
  <img alt="Desktop" src="https://img.shields.io/badge/desktop-KDE%20Plasma%206.7-00b4d8">
  <img alt="Arquitetura" src="https://img.shields.io/badge/arch-amd64-444">
  <img alt="Status" src="https://img.shields.io/badge/vers%C3%A3o%202.2-BETA-orange">
</p>

<p align="center"><a href="#download-e-instalação"><b>Baixar</b></a> · <a href="#veja-em-ação"><b>Ver em ação</b></a> · <a href="#veja-funcionando"><b>Ver telas</b></a> · <a href="#o-que-vem-pronto"><b>O que vem pronto</b></a></p>

![PaduaOS](assets/banner.jpg)

## Por que você vai querer testar

| 🧠 IA só sua | 👁️ Ela enxerga | 🛡️ Ataque e defesa | ⚖️ Privacidade no DNA |
|---|---|---|---|
| Converse com modelos que rodam na sua máquina. Sem mensalidade, e seus dados ficam com você. | Detecte pessoas e veículos em vídeo com YOLO, já instalado. | Nmap, Metasploit, Wireshark e um arsenal pronto para o seu laboratório. | Anonimização de vídeo e kit LGPD para começar certo. |

- ⚡ **Sem horas de configuração:** IA e ferramentas esperando por você.
- 💾 **Experimente sem medo:** rode pelo pendrive sem tocar no disco.
- 🎯 **Instalou, usou:** assistente gráfico em português.
- ✨ **Com a cara do PaduaOS:** visual próprio, do boot à área de trabalho.
- 🧩 **Cresça quando quiser:** Open WebUI e OpenBot a um atalho de distância (requer internet).

## Veja em ação

### 👁️ Ele conta pessoas e veículos

[![Detecção com YOLO](assets/videos/yolo.gif)](assets/videos/yolo-deteccao.mp4)

[▶ Vídeo completo](assets/videos/yolo-deteccao.mp4)

### 🕶️ E protege a identidade de quem aparece

![Original à esquerda, anonimizado à direita](assets/videos/anonimizacao.gif)

[▶ Original](assets/videos/original.mp4) · [▶ Anonimizado](assets/videos/anonimizado.mp4)

> A anonimização é automática e pode falhar, principalmente com pessoas distantes. Placas de veículos não são desfocadas. Revise o resultado antes de compartilhar.

<sub>Cena: [Diagonal Crosswalk Yonge Dundas](https://commons.wikimedia.org/wiki/File:DiagonalCrosswalkYongeDundas.webm), Wikimedia Commons, CC0. Trecho recortado.</sub>

## Veja funcionando

![Área de trabalho do PaduaOS](assets/telas/area-de-trabalho.jpg)

| Tela de inicialização | Monitor do sistema (btop) |
|---|---|
| ![Tela de inicialização](assets/telas/inicializacao.jpg) | ![btop](assets/telas/monitor-btop.jpg) |

| Kit LGPD | Instalador gráfico |
|---|---|
| ![Kit LGPD](assets/telas/kit-lgpd.jpg) | ![Instalador](assets/telas/instalador.jpg) |

| Menu de inicialização | Menu de aplicativos |
|---|---|
| ![Menu de inicialização](assets/telas/menu-de-boot.jpg) | ![Menu de aplicativos](assets/telas/menu-de-aplicativos.jpg) |

<sub>Capturas da versão 2.2 BETA, feitas em máquina virtual.</sub>

## O que vem pronto

### Inteligência artificial

| Software | Para que serve |
|---|---|
| [Ollama](https://ollama.com) | Executa modelos de linguagem localmente |
| [Open WebUI](https://openwebui.com) 0.14.3 | Chat no navegador. Instalado sob demanda, licença própria |
| [OpenBot](https://openbot.run) | Assistente e agentes. Instalado sob demanda |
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
| Driver NVIDIA e PyTorch CUDA | Fora da imagem (proprietários). Instalação opcional, com internet |
| btop | Monitor de CPU, memória e processos |
| Anonimizar vídeo e kit LGPD | Desfoca pessoas e traz modelos de base legal |

### Cibersegurança

| Área | Exemplos incluídos |
|---|---|
| Reconhecimento | Nmap, theHarvester, Recon-ng, Amass |
| Web | sqlmap, ffuf, Feroxbuster, Nuclei |
| Exploração | Metasploit, SET |
| Pós-exploração | NetExec, Evil-WinRM, Impacket, Mimikatz, PowerShell Empire |
| Senhas | John the Ripper, Hashcat, Hydra |
| Redes e Wi-Fi | Wireshark, Aircrack-ng, Kismet, Ettercap, Responder |
| Forense e engenharia reversa | Autopsy, Sleuth Kit, Binwalk, Radare2 |

Permanece o firmware redistribuível, necessário para Wi-Fi e outros componentes. Outras ferramentas do Kali podem ser instaladas depois, pelo gerenciador de pacotes.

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

**PaduaOS 2.2 BETA:** link e código de conferência entram aqui após a validação.

Enquanto isso, a versão anterior continua disponível: [PaduaOS 2.1](https://drive.google.com/file/d/1_8a6P4MMTW5R3jmX2cJiqRfnxG79s1dq/view?usp=sharing) (SHA256 `668160a67a1aa7494e7e13815c3b06e7bd057911464ec6ae4c3bf12b11ece0be`). Na 2.1, confira os repositórios antes de atualizar o sistema instalado.

1. Baixe a ISO.
2. Grave em um pendrive de no mínimo 16 GB.
3. Ligue o computador pelo pendrive e escolha experimentar ou instalar.

### Pendrive para instalação

- **Tamanho mínimo: 16 GB** (a ISO 2.2 tem cerca de 9,4 GB). Recomendado: 32 GB, USB 3.0 ou superior.
- A gravação **apaga todo o pendrive**. Faça cópia do que precisar antes.
- Grave o arquivo como imagem, com uma ferramenta como [Rufus](https://rufus.ie) ou [balenaEtcher](https://etcher.balena.io), e não apenas copiando o arquivo.
- Se o computador não iniciar pelo pendrive, desative o **Secure Boot** na BIOS/UEFI.

## Como a ISO é construída

Os scripts e as configurações estão na pasta [build](build).

## Uso responsável

Use as ferramentas de segurança **somente** em sistemas próprios ou com autorização formal por escrito. O uso indevido é de responsabilidade de quem o pratica.

## Créditos e licenças

Os scripts, configurações e textos deste repositório são software livre sob a licença [GPL-3.0](LICENSE).

PaduaOS é um projeto independente, construído sobre o [Kali Linux](https://www.kali.org) e o Debian. Não é afiliado nem endossado por OffSec, Kali Linux, Debian, Ollama, Open WebUI ou OpenBot. Cada software mantém sua própria licença e marca.

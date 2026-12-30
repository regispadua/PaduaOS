# Programas de terceiros: licenças e código-fonte

A licença GPL-3.0 deste repositório vale para os scripts, configurações e textos do PaduaOS. Cada programa de terceiros mantém a sua própria licença.

| Componente | Licença | Código-fonte |
|---|---|---|
| Ultralytics YOLO 8.4.265 e modelo yolo11n | AGPL-3.0 | [ultralytics v8.4.265](https://github.com/ultralytics/ultralytics/tree/v8.4.265) |
| Pacotes do sistema (Kali Rolling / Debian) | Várias, indicadas em `/usr/share/doc/<pacote>/copyright` | `apt-get source <pacote>`, com o repositório `deb-src` abaixo |
| Base de montagem da ISO | Ver o projeto | [live-build-config do Kali](https://gitlab.com/kalilinux/build-scripts/live-build-config) |

Repositório de código-fonte dos pacotes:

```
deb-src http://http.kali.org/kali/ kali-rolling main contrib non-free-firmware
```

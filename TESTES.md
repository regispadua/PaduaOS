# Testes em máquina real

## Hardware confirmado

| Placa | Computador | Secure Boot | Versão | Resultado |
|---|---|---|---|---|
| NVIDIA GeForce GTX 1050 Ti (4 GB) | 16 GB de RAM, UEFI | Desligado | 2.3.1 BETA | Aprovado |

Teste em uma máquina e uma placa, com Secure Boot desligado.

Usa outra placa? [Teste e conte pra gente](https://github.com/regispadua/PaduaOS/issues/new?template=validacao.yml).

## PaduaOS 2.3.1 BETA, 31/12/2026

**Resultado: aprovado nesta máquina.**

Ambiente: NVIDIA GeForce GTX 1050 Ti (4 GB), 16 GB de RAM, boot UEFI, Secure Boot desligado, SSD de 60 GB, kernel 7.3.7+kali.3-amd64, driver NVIDIA 550.163.01. SHA256 da ISO conferido antes da instalação.

| Item | Resultado |
|---|---|
| Instalação limpa | OK, cerca de 10 minutos |
| Login gráfico no primeiro início, antes do driver | OK |
| Driver proprietário instalado pelo assistente de IA | OK |
| Login gráfico e área de trabalho após o driver, sem ajuste manual | OK |
| Placa reconhecida pelo driver (`nvidia-smi`) | OK |
| IA local usando a placa (qwen2.5:7b) | OK, 83% na placa e 17% no processador |
| YOLO11n na placa | OK, 81 quadros/s com imagem de exemplo |
| Segundo reinício, com login e área de trabalho | OK |
| Serviços com falha | Nenhum |

O resultado vale para esta máquina. Em outros equipamentos o comportamento pode ser diferente. Versão BETA: valide antes de usar em produção.

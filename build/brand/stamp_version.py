# Grava a versao na arte, sempre a partir das copias sem rotulo (uso: python stamp_version.py "2.3.1 BETA")
import sys, os
from PIL import Image, ImageDraw, ImageFont
here = os.path.dirname(os.path.abspath(__file__))
ver = sys.argv[1]
# arquivo: (centro x, centro y) em fracao da imagem, altura da letra em fracao da largura
alvos = {'paduaos-wallpaper-v2.jpg': (.872, .665, .0125), 'paduaos-wallpaper-v2-2560.jpg': (.872, .665, .0125),
         'calamares-welcome.jpg': (.872, .665, .0125), 'slide1.png': (.872, .665, .0125),
         'paduaos-splash-isolinux.png': (.78, .60, .022)}
for f, (cx, cy, h) in alvos.items():
    im = Image.open(os.path.join(here, 'originais', f)).convert('RGB')
    font = ImageFont.truetype('C:/Windows/Fonts/segoeuib.ttf', max(10, int(im.width * h)))
    ImageDraw.Draw(im).text((im.width * cx, im.height * cy), 'VERSÃO ' + ver, font=font, fill=(122, 230, 250), anchor='mm')
    im.save(os.path.join(here, 'generated', f), quality=95)

# ESP32-S3 DevKitC-1 Case — LvSs7 Custom Edition PS4 JB dual USB-C

Créé par **LvSs7**.

## Résumé

Boîtier à clip pour la carte **ESP32-S3-DevKitC-1 N16R8** (16 Mo Flash, 8 Mo PSRAM, CH340C, 2 ports USB-C, 42 broches), **sans broches soudées** et **sans antenne externe**. Les boutons **RST** et **BOOT** s'actionnent depuis le dessus du couvercle.

Pensé pour un usage avec une PS4 : un port USB-C alimente la carte, l'autre sert à recharger une manette.

Conçu dans OpenSCAD (fichier source inclus).

## Dimensions de la carte

| Élément | Valeur |
|---|---|
| PCB (sans antenne) | 57 × 28 mm |
| Longueur avec antenne | 63.3 mm (l'antenne dépasse de 6.3 mm) |
| Largeur de l'antenne | 18 mm, centrée |
| Hauteur dessous PCB → haut des ports USB-C | 4 mm |
| Zone d'appui utile des boutons RST / BOOT | Ø 1 mm |
| Hauteur totale du boîtier fermé | environ 9.7 mm (maximum visé : 10 mm) |

Le nombre de broches (42 ou 44) n'affecte pas les dimensions du PCB.

## Caractéristiques

- **Fermeture à clip** : crêtes sur la jupe du couvercle et rainures dans le fond.
- **Boutons RST et BOOT** : chaque bouton a une languette flexible découpée dans le couvercle, avec un bout arrondi concentrique au bouton et une pastille d'appui arrondie. Dessous, un plongeur conique (base Ø 4 mm, pointe plate Ø 1.5 mm) vise le centre du bouton du PCB.
- **Antenne libre** : l'antenne dépasse dans une zone dégagée de la cavité. Aucun appui, aucune paroi ni aucune pastille du couvercle ne la touche.
- **Maintien du PCB** : rebord avant et appuis dans les coins arrière sous la carte. Quatre pastilles de maintien dans le couvercle appuient sur les coins du PCB. Deux petits arrêts derrière la carte limitent son glissement.
- **Deux ouvertures USB-C** aux coins arrondis, assez grandes pour laisser passer un câble (environ 10.4 × 4.8 mm). Le rebord du couvercle est découpé en face de ces trous pour ne pas les masquer.
- **Logo PlayStation** gravé sur le couvercle, centré entre le bouton RST et le bord du couvercle.
- **Ventilation hexagonale** sur le couvercle : un grand hexagone central et 8 hexagones plus petits autour, tous de côtés égaux. La LED RGB est visible à travers l'un des hexagones extérieurs.
- **Texte « PS4 JB »** gravé sur la paroi latérale gauche, centré en longueur et en hauteur.
- **Trou d'éjection** au fond pour sortir la carte sans forcer.

## Fichiers

- `boitier_ESP32S3_PS4JB.scad` : source OpenSCAD paramétrique.
- `playstation.svg` : logo gravé sur le couvercle. Il doit rester dans le même dossier que le `.scad`.

## Impression 3D

- **Imprimante** : Bambu Lab
- **Matériau recommandé** : PLA
- **Buse** : 0.4 mm
- **Hauteur de couche** : 0.2 mm
- **Périmètres** : 2 à 3
- **Remplissage** : 15–20 %
- **Supports** : aucun nécessaire

Orientation d'impression :

- **Fond (`bottom`)** : à plat, ouverture vers le haut.
- **Couvercle (`lid`)** : retourné, face extérieure vers le bas. Les plongeurs coniques sont ainsi imprimables sans support.

Choisir la pièce avec la variable `part` en haut du fichier : `"bottom"`, `"lid"`, `"assembly"` ou `"cutaway"`.

## Assemblage

1. Insérez la carte dans le fond, côté USB vers l'ouverture avant. L'antenne reste dans la zone libre à l'arrière.
2. Clipsez le couvercle en alignant les crêtes avec les rainures. Un léger clic confirme le verrouillage.
3. Appuyez sur les pastilles du couvercle pour actionner RST et BOOT.
4. Pour ouvrir, faites levier délicatement à l'avant.

## Paramètres principaux (OpenSCAD)

Tout est paramétrable en haut du fichier.

| Paramètre | Rôle |
|---|---|
| `pcb_w`, `pcb_l` | dimensions du PCB sans antenne |
| `ant_len`, `ant_w`, `ant_air` | longueur, largeur de l'antenne et vide derrière sa pointe |
| `lid_gap` | jeu entre le haut des USB-C et le couvercle (donne la hauteur totale) |
| `usb_open_w`, `usb_open_h`, `usb_corner_r` | ouvertures USB-C |
| `rst_from_ant`, `boot_from_ant`, `btn_edge`, `btn_side`, `btn_h` | position et hauteur des boutons |
| `plongeur_pointe`, `plg_base`, `tab_w`, `tab_t` | plongeurs et languettes |
| `hex_s`, `hex_s_center`, `hex_ring_r` | ventilation hexagonale |
| `led_x`, `led_from_usb` | position de la LED RGB |
| `use_svg`, `logo_file`, `logo_size` | logo |
| `side_text_str`, `side_text_size` | texte latéral |

## Galerie d'images

Les images se trouvent dans le dossier `images/`.

### Aperçu du boîtier assemblé
![Aperçu du boîtier assemblé](images/preview_assembly.png)

### Aperçu du fond (bottom)
![Aperçu du fond](images/preview_bottom.png)

### Aperçu du fond (bottom), vue 2
![Aperçu du fond, vue 2](images/preview_bottom%202.png)

### Aperçu du couvercle (lid)
![Aperçu du couvercle](images/preview_lid.png)

### Aperçu du couvercle (lid), vue 2
![Aperçu du couvercle, vue 2](images/preview_lid%202.png)

### Cotes de la carte ESP32-S3
![Cotes de la carte ESP32-S3](images/dimensions_esp32s3.png)

## Crédits

- Créé par LvSs7.
- Modèle Custom PS4 JB by LvSs7.
- Généré avec l'aide de Perplexity.
- Logo : icône « PlayStation » de la collection Ionicons, obtenue via SVG Repo. La marque PlayStation appartient à son propriétaire.

# TranscriptoBILL
Meme principe que le cactus dans la vraie vie, quand on le touche on se pique et c'est chiant sa mere.

## Prerequis
0. Clone le git:
```sh
git clone https://gitlab.etu.umontpellier.fr/RaphaelRibes/transcriptomics.git
```

0. (Recommander) Vider les logs:
```sh
pixi run clear
```

1. Installer pixi:
```sh
curl -fsSL https://pixi.sh/install.sh | sh
```

2. Installer l'environement:
```sh
pixi install
```


## Comment ca marche ?
1. Installer l'image sif:
```sh
pixi run dl_sif
```

2. Faire tourner la pipeline:
```sh
pixi run all_pangenome
```

3. Faire les representations:
```sh
pixi run all_odgi
```

Tada ! (3 jours de galere j'ai envie de me foutre en l'air)

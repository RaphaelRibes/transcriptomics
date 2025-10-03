# TranscriptoBILL
Meme principe que le cactus dans la vraie vie, quand on le touche on se pique et c'est chiant sa mere.

## Prerequis
0. Clone le git:
```sh
git clone https://gitlab.etu.umontpellier.fr/RaphaelRibes/transcriptomics.git
```

0. (Recommande) Vider les logs:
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
pixi run 1_dl_sif
```
2. Faire tourner Kraken2:
```sh
pixi run 2_all_kraken
```

3. Retirer la conta une fois que tout les jobs kraken soit fini
```sh
pixi run 3_apply_kraken
```
4. Faire tourner ragtag (scaffolding)
```sh
pixi run 4_scaffold
```

5. Faire tourner le pipeline cactus-pangenome:
```sh
pixi run 5_all_pangenome raw
pixi run 5_all_pangenome ragtag
```

6. Pendant que cactus tourne, faire tounrer pggb (attention lui tourne en srun):
```sh
pixi run 6_pggb raw
pixi run 6_pggb ragtag
```

7. Faire tourner QUAST
```
pixi run 7_all_quast
```

Tada ! (4 jours de galere j'ai envie de me foutre en l'air)

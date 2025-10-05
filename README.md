# TranscriptoBILL
Workflow we used to study the pangenome

## Prerequis
0. Clone the git:
```sh
git clone https://gitlab.etu.umontpellier.fr/RaphaelRibes/transcriptomics.git
```

0. (Recommanded) Empty the logs:
```sh
pixi run clear
```

1. Install pixi:
```sh
curl -fsSL https://pixi.sh/install.sh | sh
```

1.1 (Optionnal) Enable autocompletion with pixi:
```sh
eval "$(pixi completion --shell bash)"
```

2. Install the environement:
```sh
pixi install
```


## What do I do ?
1. Install the sif images:
```sh
pixi run 1_dl_sif
```
2. Run `kraken2`:
```sh
pixi run 2_all_kraken
```

3. Remove the contamination AFTER the `kraken2` jobs are done (check with `squeue`):
```sh
pixi run 3_apply_kraken
```
4. Run ragtag (scaffolding):
```sh
pixi run 4_scaffold
```

5. Run `cactus-pangenome`:
```sh
pixi run 5_all_pangenome raw
pixi run 5_all_pangenome raw
```

6. While it's running, run `pggb` (beware this one is in `srun`):
```sh
pixi run 6_pggb raw trunc
pixi run 6_pggb raw full
pixi run 6_pggb ragtag trunc
pixi run 6_pggb ragtag full
```

7. Run `QUAST`:
```
pixi run 7_all_quast
```

8. Run `bandage` for visualisation:
```sh
pixi run 8_visualization
```

Tada ! (5 jours de galere j'ai envie de me foutre en l'air)

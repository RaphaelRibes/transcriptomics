# Chemin vers votre fichier de sortie
OUTPUT_FILE="data/P90-P15_all_renamed.fasta"

# On vide le fichier de sortie s'il existe déjà
> "$OUTPUT_FILE"

# La liste de tous vos fichiers d'entrée
FILES="/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P90/P90-1_merged.fastq_flye/assembly.fasta \
/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P90/P90-2_merged.fastq_flye/assembly.fasta \
/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P90/P90-6_merged.fastq_flye/assembly.fasta \
/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P15/P15-1_barcode11_Veli.fastq_flye/assembly.fasta \
/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P15/P15-6_barcode12_Veli.fastq_flye/assembly.fasta"

# On boucle sur chaque fichier
for file in $FILES; do
  # 1. Extraire le nom de l'échantillon (ex: P90-1) à partir du chemin
  # On prend le nom du dossier parent, puis on nettoie le nom.
  sample_full=$(basename $(dirname "$file"))
  sample=$(echo "$sample_full" | sed -E 's/(_merged|_barcode).+//')
  
  # 2. Utiliser awk pour ajouter le nom de l'échantillon comme préfixe
  # et ajouter le résultat au fichier de sortie
  awk -v prefix="${sample}_" '/^>/ {sub(/^>/, ">"prefix); print} !/^>/ {print}' "$file" >> "$OUTPUT_FILE"
done

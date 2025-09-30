J'ai demande a Gemini Pro 2.5, il m'a dit que ca vient d'une difference d'encodage entre windows et unix.
J'ai done tape `sed -i 's/\r$//' KHV-U.fasta` pour retirer les carateres cheloux.
Y'a une diff de taille de 4Ko, j'ai check la difference de sequence avec `diff <(grep -v '^>' /students/BILL/ref/KHV-U.fasta | tr -d '\n\r') <(grep -v '^>' test/KHV-U.fasta | tr -d '\n\r')`
Cette derniere ne ressort rien donc les fichier sont identiques.

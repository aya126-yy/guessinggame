#!/usr/bin/env bash
# Deviner le nombre de fichiers du répertoire actuel

# Compte les fichiers (sans les dossiers ni les fichiers cachés)
count_files() {
    ls -p | grep -v / | wc -l
}

total=$(count_files)
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
    read -r -p "Votre estimation : " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier."
    elif (( 10#$guess < total ))
    then
        echo "Trop bas !"
    elif (( 10#$guess > total ))
    then
        echo "Trop élevé !"
    else
        break
    fi
done

echo "Félicitations, vous avez trouvé !"

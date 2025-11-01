#!/usr/bin/env bash

# guessinggame.sh
# Jeu pour deviner le nombre de fichiers dans le répertoire actuel

# Définition d'une fonction qui compte les fichiers
function compter_fichiers {
    # Compte le nombre de fichiers dans le répertoire courant
    local nombre=$(ls -1 | wc -l)
    echo $nombre
}

echo "Bienvenue dans le jeu du nombre de fichiers !"
echo "Pouvez-vous deviner combien de fichiers se trouvent dans le répertoire actuel ?"

nombre_correct=$(compter_fichiers)
reponse=-1

# Boucle jusqu’à ce que l’utilisateur trouve la bonne réponse
while [[ $reponse -ne $nombre_correct ]]
do
    echo -n "Entrez votre estimation : "
    read reponse

    # Vérifie que l'entrée est un nombre
    if [[ ! $reponse =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre valide."
        continue
    fi

    if [[ $reponse -lt $nombre_correct ]]; then
        echo "Trop bas ! Essayez encore."
    elif [[ $reponse -gt $nombre_correct ]]; then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations 🎉 Vous avez trouvé le bon nombre : $nombre_correct"
    fi
done

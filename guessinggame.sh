#!/usr/bin/env bash
# Projet Guessing Game
# Compte les fichiers du repertoire actuel

compter_fichiers() {
  ls -1 | wc -l
}

verifier_reponse() {
  if [[ $1 -eq $2 ]]; then
    echo "Félicitations ! Vous avez trouvé le nombre correct de fichiers."
    return 0
  elif [[ $1 -lt $2 ]]; then
    echo "Votre estimation est trop basse. Essayez à nouveau."
    return 1
  else
    echo "Votre estimation est trop haute. Essayez à nouveau."
    return 1
  fi
}

nombre_fichiers=$(compter_fichiers)
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while true; do
  read -p "Votre réponse : " reponse
  if verifier_reponse "$reponse" "$nombre_fichiers"; then
    break
  fi
done

echo "Merci d'avoir joué !"
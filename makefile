all: README.md

README.md: guessinggame.sh
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "## Date et heure d'exécution du makefile" >> README.md
	date >> README.md
	echo "" >> README.md
	echo "## Nombre de lignes de code dans guessinggame.sh" >> README.md
	wc -l < guessinggame.sh >> README.md

clean:
	rm -f README.md
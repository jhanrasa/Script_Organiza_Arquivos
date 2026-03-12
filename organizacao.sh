#!/bin/bash

mkdir -p "organizacao"
mkdir -p organizacao/textos
mkdir -p organizacao/imagens
mkdir -p organizacao/codigos
mkdir -p organizacao/outros

contador=0

for arquivo in organizacao/*; do
	if [ -f "$arquivo" ]; then
		terminacao="${arquivo##*.}"
		case "$terminacao" in
			txt|pdf)
				mv "$arquivo" organizacao/textos/
				((contador++))
				;;
			jpg|png)
				mv "$arquivo" organizacao/imagens/
				((contador++))
				;;
			c|sh)
				mv "$arquivo" organizacao/codigos/
				((contador++))
				;;
			*)
				mv "$arquivo" organizacao/outros/
				((contador++))
				;;
		esac
	fi
done

echo "Organização concluída com sucesso !"
echo "Total de arquivos movidos: $contador"

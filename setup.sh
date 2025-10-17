#!/bin/bash

# Script de configuração do projeto LaTeX

echo "Configurando projeto de Aprendizado de Máquinas..."

# Criar diretórios se não existirem
mkdir -p backup bibliography data images sections styles old

# Verificar se XeLaTeX está instalado
if ! command -v xelatex &> /dev/null; then
    echo "Erro: XeLaTeX não está instalado!"
    echo "Instale o TeXLive: sudo apt-get install texlive-xetex"
    exit 1
fi

# Verificar se bibtex está instalado
if ! command -v bibtex &> /dev/null; then
    echo "Erro: BibTeX não está instalado!"
    echo "Instale o TeXLive: sudo apt-get install texlive-bibtex-extra"
    exit 1
fi

echo "Configuração concluída!"
echo "Para compilar o artigo, execute: make"

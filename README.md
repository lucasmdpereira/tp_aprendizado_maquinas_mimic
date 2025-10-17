# Projeto de Aprendizado de Máquinas - Predição de Mortalidade com MIMIC

Este projeto contém um artigo científico sobre predição de mortalidade intrahospitalar utilizando dados do MIMIC-IV e técnicas de Machine Learning, seguindo o template REIC (Revista Eletrônica de Iniciação Científica em Computação).

## Estrutura do Projeto

```
TP/
├── Paper.tex                    # Arquivo principal do artigo
├── Makefile                     # Automação de compilação
├── setup.sh                     # Script de configuração inicial
├── bibliography/                # Arquivos de referências bibliográficas
│   └── refs.bib                # Referências bibliográficas
├── styles/                     # Estilos e classes LaTeX
│   ├── sbc2025.cls            # Classe do template REIC
│   ├── aas_macros.sty         # Macros adicionais
│   └── apalike-sol.bst        # Estilo bibliográfico
├── sections/                   # Seções do artigo
│   ├── introducao.tex         # Seção de introdução
│   ├── metodologia.tex        # Seção de metodologia
│   ├── resultados.tex         # Seção de resultados
│   ├── discussao.tex          # Seção de discussão
│   ├── conclusao.tex          # Seção de conclusão
│   └── declaracoes.tex        # Declarações
├── data/                       # Dados utilizados no projeto
│   ├── first_day_vitalsign.csv # Dataset MIMIC-IV
│   ├── s41597-022-01899-x.pdf  # Referência MIMIC-IV
│   └── ocx084.pdf              # Referência MIMIC Code Repository
└── outputs/                    # Arquivos gerados
    └── Paper.pdf               # PDF final do artigo
```

## Configuração Inicial

Para configurar o ambiente de desenvolvimento:

```bash
# Executar script de configuração
./setup.sh
```

O script `setup.sh` irá:
- Criar diretórios necessários (`outputs/`, `backup/`)
- Verificar dependências LaTeX
- Configurar permissões dos scripts

## Compilação

### Usando Makefile (Recomendado)

```bash
# Compilar o artigo completo
make all

# Limpar arquivos auxiliares
make clean

# Limpar tudo (incluindo PDF)
make cleanall

# Forçar recompilação
make force
```

### Compilação Manual

```bash
# Compilação completa com bibliografia
xelatex Paper.tex
bibtex Paper
xelatex Paper.tex
xelatex Paper.tex
```

### Compilação Rápida (sem bibliografia)

```bash
xelatex Paper.tex
```

## Requisitos

### Sistema
- LaTeX (XeLaTeX)
- Make (opcional, para automação)
- Bash (para setup.sh)

### Pacotes LaTeX
- `sbc2025` - Classe do template REIC
- `aas_macros` - Macros adicionais
- `tabularray` - Tabelas avançadas
- `hyperref` - Links e referências
- `babel` - Suporte a português
- `fontspec` - Fontes (XeLaTeX)

## Dados

O projeto utiliza dados do MIMIC-IV:
- **Dataset**: `data/first_day_vitalsign.csv` (73.182 pacientes, 30 parâmetros)
- **Período**: Primeiras 24 horas de internação na UTI
- **Variáveis**: Sinais vitais, demográficas, mortalidade
- **Fonte**: Beth Israel Deaconess Medical Center, Boston

## Metodologia

1. **Extração**: Scripts SQL do MIMIC Code Repository
2. **Pré-processamento**: KNN Imputation, SMOTE, StandardScaler
3. **Modelos**: Random Forest, XGBoost, Naïve Bayes, Árvore de Decisão
4. **Avaliação**: AUC, Recall, Precisão, F1-Score

## Estrutura Modular

O artigo está dividido em seções modulares:
- `sections/introducao.tex` - Contexto e justificativa
- `sections/metodologia.tex` - Metodologia detalhada
- `sections/resultados.tex` - Resultados experimentais
- `sections/discussao.tex` - Análise e discussão
- `sections/conclusao.tex` - Conclusões e trabalhos futuros

## Troubleshooting

### Erro de Compilação
```bash
# Limpar arquivos auxiliares
make clean

# Recompilar
make all
```

### Problemas de Fontes
```bash
# Verificar se XeLaTeX está instalado
xelatex --version

# Instalar fontes necessárias (Ubuntu/Debian)
sudo apt-get install texlive-fonts-recommended
```

### Problemas de Bibliografia
```bash
# Recompilar bibliografia
bibtex Paper
xelatex Paper.tex
```

## Autor

Projeto de Aprendizado de Máquinas - Universidade Federal de São João del-Rei

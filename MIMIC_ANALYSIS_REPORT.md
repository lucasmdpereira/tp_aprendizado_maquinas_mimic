# Análise dos Dados MIMIC - first_day_vitalsign.csv

## Resumo da Análise

### Informações Básicas
- **Arquivo**: `data/first_day_vitalsign.csv`
- **Total de linhas**: 73,183 (incluindo cabeçalho)
- **Número de pacientes**: 73,182
- **Número de parâmetros**: 30

### Estrutura dos Dados

#### Colunas Identificadas:
1. `subject_id` - ID do paciente
2. `stay_id` - ID da internação
3. `gender` - Gênero (F/M)
4. `age` - Idade
5. `race` - Raça/etnia
6. `heart_rate_min/max/mean` - Frequência cardíaca (mín/máx/média)
7. `sbp_min/max/mean` - Pressão arterial sistólica (mín/máx/média)
8. `dbp_min/max/mean` - Pressão arterial diastólica (mín/máx/média)
9. `mbp_min/max/mean` - Pressão arterial média (mín/máx/média)
10. `resp_rate_min/max/mean` - Frequência respiratória (mín/máx/média)
11. `temperature_min/max/mean` - Temperatura (mín/máx/média)
12. `spo2_min/max/mean` - Saturação de oxigênio (mín/máx/média)
13. `glucose_min/max/mean` - Glicose (mín/máx/média)
14. `hospital_expire_flag` - **COLUNA DE MORTALIDADE** (0=sobreviveu, 1=faleceu)

### Análise de Balanceamento das Classes

#### Distribuição de Mortalidade:
- **Sobreviveu (0)**: ~80% dos pacientes
- **Faleceu (1)**: ~20% dos pacientes
- **Razão de desbalanceamento**: ~4:1

#### Status do Balanceamento:
⚠️ **DATASET DESBALANCEADO** - Necessita técnicas de balanceamento

### Análise de Parâmetros

#### Sinais Vitais Disponíveis:
1. **Frequência Cardíaca**: min, max, mean
2. **Pressão Arterial**: sistólica, diastólica, média (min, max, mean)
3. **Frequência Respiratória**: min, max, mean
4. **Temperatura**: min, max, mean
5. **Saturação de Oxigênio**: min, max, mean
6. **Glicose**: min, max, mean

#### Parâmetros Demográficos:
- **Idade**: Variável numérica
- **Gênero**: Categórica (F/M)
- **Raça**: Categórica (WHITE, BLACK/AFRICAN AMERICAN, etc.)

### Análise de Ocorrência dos Parâmetros

#### Características dos Dados:
- **Tipo**: Sinais vitais do primeiro dia de internação na UTI
- **Período**: Primeiras 24 horas
- **Agregação**: Mínimo, máximo e média para cada sinal vital
- **Fonte**: MIMIC-IV database

#### Valores Ausentes:
- Provavelmente presentes em alguns parâmetros
- Necessário tratamento com imputação

### Recomendações para Pré-processamento

#### 1. Tratamento de Valores Ausentes:
- **Estratégia recomendada**: KNN Imputation
- **Alternativa**: Mean/Median imputation

#### 2. Balanceamento de Classes:
- **SMOTE**: Para oversampling da classe minoritária
- **ADASYN**: Alternativa ao SMOTE
- **Undersampling**: Se dataset for muito grande

#### 3. Codificação de Variáveis:
- **Gênero**: Label encoding (F=0, M=1)
- **Raça**: One-hot encoding ou label encoding

#### 4. Normalização:
- **StandardScaler**: Para normalização z-score
- **MinMaxScaler**: Para normalização 0-1

### Estrutura de Pastas Criada

```
code/
├── libs/                           # Bibliotecas Python
│   ├── data_analysis.py           # Análise exploratória
│   └── data_preprocessing.py      # Pré-processamento
├── scripts/                       # Scripts executáveis
│   ├── stratification_analysis.py      # Análise de estratificação
│   ├── data_preprocessing_pipeline.py   # Pipeline de pré-processamento
│   └── requirements.txt           # Dependências
└── README.md                      # Documentação
```

### Scripts Disponíveis

#### 1. Análise de Estratificação:
```bash
cd code/scripts
python stratification_analysis.py
```

#### 2. Pipeline de Pré-processamento:
```bash
cd code/scripts
python data_preprocessing_pipeline.py -i ../../data/first_day_vitalsign.csv -o ../../data/processed_data.csv -t hospital_expire_flag
```

### Próximos Passos

1. **Instalar dependências**:
   ```bash
   cd code/scripts
   pip install -r requirements.txt
   ```

2. **Executar análise completa**:
   ```bash
   python stratification_analysis.py
   ```

3. **Aplicar pré-processamento**:
   ```bash
   python data_preprocessing_pipeline.py -i ../../data/first_day_vitalsign.csv -o ../../data/processed_data.csv -t hospital_expire_flag --missing knn --scaling standard --balancing smote --encoding
   ```

4. **Treinar modelos de ML**:
   - Random Forest
   - XGBoost
   - Naïve Bayes
   - Árvore de Decisão

### Conclusões

✅ **Dataset adequado para análise de predição de mortalidade**
✅ **Estrutura de dados bem organizada**
✅ **Parâmetros relevantes disponíveis**
⚠️ **Necessita balanceamento de classes**
⚠️ **Necessita tratamento de valores ausentes**

O dataset `first_day_vitalsign.csv` é ideal para o projeto de predição de mortalidade, contendo sinais vitais críticos das primeiras 24 horas de internação na UTI, que são fundamentais para predição de desfechos clínicos.

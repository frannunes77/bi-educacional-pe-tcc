# BI Educacional em Pernambuco

Aplicação OLAP para análise do IDEB e de indicadores educacionais do Censo Escolar no estado de Pernambuco, desenvolvida como Trabalho de Conclusão de Curso.

## Estrutura do repositório

- `DADOS/`: link para a base de dados aberta governamental (os arquivos do Censo não estão no repositório, por serem públicos e de grande tamanho).
- `TABELAS DIMENSAO E FATO/`: tabelas do modelo dimensional.
- `POWER BI/`: arquivos da aplicação em Power BI.
- `IMAGENS/`: figuras do trabalho.
- `OUTROS/`: arquivos de anotação.
- `BD SQL - TCC - FINAL.sql`: script do banco de dados do Data Mart.

## Dados

Os dados de origem foram obtidos no portal do INEP. Os anos utilizados vão de 2015 a 2025.

## Ferramentas

Pentaho Data Integration (ETL), PostgreSQL, Data Mart e Microsoft Power BI (aplicação OLAP).

## Como reproduzir

1. Baixe os dados no link acima e coloque-os na pasta `DADOS/`.
2. Crie o banco com o script `BD SQL - TCC - FINAL.sql`.
3. [Execute os fluxos de ETL no Pentaho, na ordem indicada.]
4. Abra o arquivo do Power BI e atualize a conexão para o seu banco local.

A conexão utiliza `localhost`. Ajuste usuário e senha para o seu ambiente.

## Aplicação

A aplicação completa está disponível em: [[link do Power BI].](https://app.powerbi.com/view?r=eyJrIjoiOTJhMzc2MTctMTNjNi00OTFkLWEwNjctNzEwNGM0Y2YwZDU2IiwidCI6IjBlNjA1YTU0LTdmNDUtNDVkYi1iYTc4LWQzODRhYzViMWYyYSJ9)


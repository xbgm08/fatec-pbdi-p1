-- Enunciado 1 - Base de dados e criação de tabela
CREATE TABLE tb_titanic (
    cod_passenger SERIAL PRIMARY KEY,
    survived BOOLEAN,
    pclass INTEGER,
    sex VARCHAR (10),
    fare NUMERIC (10, 4),
    embarked CHAR (1)
)
-- Enunciado 1 - Base de dados e criação de tabela
CREATE TABLE tb_titanic (
    cod_passenger SERIAL PRIMARY KEY,
    survived BOOLEAN,
    pclass INTEGER,
    sex VARCHAR (10),
    fare NUMERIC (10, 4),
    embarked CHAR (1)
)

-- Enunciado 2 - Sobrevivência em função da classe social
DO $$
DECLARE
    cur_sobreviventes REFCURSOR;
    v_total_sobreviventes INT;
BEGIN    
    OPEN cur_sobreviventes FOR 
        SELECT 
            COUNT(*) 
        FROM tb_titanic 
        WHERE 
            survived = TRUE AND pclass = 1;
    
    FETCH cur_sobreviventes INTO v_total_sobreviventes;
    
    RAISE NOTICE 'O número de passageiros sobreviventes da primeira classe é: %', v_total_sobreviventes;
    
    CLOSE cur_sobreviventes;
END;
$$;
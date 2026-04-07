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

-- Enunciado 3 - Sobrevivência em função do gênero
DO $$
DECLARE
	cur_passengers REFCURSOR;
	v_total_passenger RECORD;
	v_sex VARCHAR(200) := 'female';
	v_tabela_titanic VARCHAR(200) := 'tb_titanic';
BEGIN
	OPEN cur_passengers FOR EXECUTE
		format (
			'
			SELECT 
				COUNT (*)
			FROM
				%s
			WHERE 
				sex = $1
				AND	survived = true
			'
		,
		v_tabela_titanic
		) USING v_sex;

	FETCH cur_passengers INTO v_total_passenger;

    IF v_total_passenger IS NULL OR v_total_passenger = 0 THEN
        RAISE NOTICE '-1';
    END IF;

	RAISE NOTICE '%', v_total_passenger;

    CLOSE cur_passengers;
END;
$$

-- Enunciado 4 - Tarifa versus embarque
DO $$
DECLARE
    cur_passengers CURSOR FOR 
        SELECT * FROM tb_titanic;
    v_passenger RECORD;
    v_somador INT;
BEGIN
    OPEN cur_passengers;
    v_somador := 0;
    LOOP
        FETCH cur_passengers INTO v_passenger;
        EXIT WHEN NOT FOUND;
        IF v_passenger.fare > 50  AND v_passenger.embarked = 'C' THEN
            v_somador := v_somador + 1;
        END IF;
    END LOOP;
    RAISE NOTICE 'O número de passageiros que pagaram mais de 50 e embarcaram em Cherbourg é: %', v_somador;
    CLOSE cur_passengers;
END;
$$

-- Enunciado 5 Limpeza de valores NULL
DO $$
DECLARE
    cur_passengers REFCURSOR;
    v_passenger RECORD;
BEGIN
    OPEN cur_passengers SCROLL FOR SELECT * FROM tb_titanic;
    LOOP
        FETCH cur_passengers INTO v_passenger;
        
        EXIT WHEN NOT FOUND;

        IF v_passenger.survived IS NULL OR v_passenger.pclass IS NULL OR v_passenger.sex IS NULL OR v_passenger.fare IS NULL OR v_passenger.embarked IS NULL THEN
            RAISE NOTICE 'Passageiro a ser removido: %', v_passenger;
            DELETE FROM tb_titanic WHERE cod_passenger = v_passenger.cod_passenger;
        END IF;
    END LOOP;

    LOOP
        FETCH BACKWARD FROM cur_passengers INTO v_passenger;

        EXIT WHEN NOT FOUND;

        RAISE NOTICE 'Passageiro restante: %', v_passenger;
    END LOOP;
    CLOSE cur_passengers;
END;
$$
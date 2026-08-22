CREATE SCHEMA educacao;

SET search_path TO educacao;

CREATE USER airbyte PASSWORD 'airbyte';

GRANT USAGE ON SCHEMA educacao TO airbyte;

GRANT SELECT ON ALL TABLES IN SCHEMA educacao TO airbyte;

ALTER DEFAULT PRIVILEGES IN SCHEMA educacao GRANT SELECT ON TABLES TO airbyte;

ALTER USER airbyte REPLICATION LOGIN;

CREATE TABLE cursos (id INTEGER, name VARCHAR(255));

INSERT INTO cursos (id, name) VALUES (1, 'Curso 1');


# Insere registros no banco de dados
INSERT INTO cursos VALUES(1000, 'FCD');
INSERT INTO cursos VALUES(1001, 'FED');
INSERT INTO cursos VALUES(1002, 'FADA');
INSERT INTO cursos VALUES(1003, 'FAD');
INSERT INTO cursos VALUES(1004, 'FEI');
INSERT INTO cursos VALUES(1005, 'FEM');

# Criação de um slot de replicação para o banco de dados educacao

SELECT pg_create_logical_replication_slot('educacao', 'pgoutput');

CREATE PUBLICATION pub1 for TABLE cursos;

# Manipulação de dados no banco de dados educacao
INSERT INTO cursos (id, name) VALUES (1006, 'FIAMED');

DELETE FROM cursos WHERE name='FEI';





-- Script SQL para criar as tabelas manualmente
-- Habilitar extensão UUID
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE IF NOT EXISTS categorias (
    pk_id SERIAL PRIMARY KEY,
    nome VARCHAR(50) UNIQUE NOT NULL,
    id UUID NOT NULL DEFAULT uuid_generate_v4()
);

CREATE TABLE IF NOT EXISTS centros_treinamento (
    pk_id SERIAL PRIMARY KEY,
    nome VARCHAR(50) UNIQUE NOT NULL,
    endereco VARCHAR(60) NOT NULL,
    proprietario VARCHAR(30) NOT NULL,
    id UUID NOT NULL DEFAULT uuid_generate_v4()
);

CREATE TABLE IF NOT EXISTS atletas (
    pk_id SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    idade INTEGER NOT NULL,
    peso FLOAT NOT NULL,
    altura FLOAT NOT NULL,
    sexo VARCHAR(1) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    categoria_id INTEGER NOT NULL,
    centro_treinamento_id INTEGER NOT NULL,
    id UUID NOT NULL DEFAULT uuid_generate_v4(),
    FOREIGN KEY (categoria_id) REFERENCES categorias(pk_id),
    FOREIGN KEY (centro_treinamento_id) REFERENCES centros_treinamento(pk_id)
);

-- Criar tabela de versões do Alembic
CREATE TABLE IF NOT EXISTS alembic_version (
    version_num VARCHAR(32) NOT NULL PRIMARY KEY
);

-- Inserir versão inicial
INSERT INTO alembic_version (version_num) VALUES ('c006e8463eb4') ON CONFLICT (version_num) DO NOTHING;


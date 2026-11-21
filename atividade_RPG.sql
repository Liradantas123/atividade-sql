-- ATIVIDADE SENAI - BANCO DE DADOS RPG

-- Selecionar o banco de dados
USE RPG;
GO

-- Tabela de usuarios
CREATE TABLE USUARIOS (
    UsuarioId INT PRIMARY KEY IDENTITY(1,1),
    Email VARCHAR(150) NOT NULL,
    Senha VARCHAR(255) NOT NULL
);
GO

-- Tabela de classes
CREATE TABLE CLASSES (
    ClasseId INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(100) NOT NULL,
    Descricao VARCHAR(500)
);
GO

-- Tabela de habilidades
CREATE TABLE HABILIDADES (
    HabilidadeId INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(100) NOT NULL
);
GO

-- Tabela de personagens
CREATE TABLE PERSONAGENS (
    PersonagemId INT PRIMARY KEY IDENTITY(1,1),
    NomePersonagem VARCHAR(100) NOT NULL,
    UsuarioId INT NOT NULL,
    ClasseId INT NOT NULL,

    FOREIGN KEY (UsuarioId) REFERENCES USUARIOS(UsuarioId),
    FOREIGN KEY (ClasseId) REFERENCES CLASSES(ClasseId)
);
GO

-- Tabela de relacionamento entre classes e habilidades
CREATE TABLE CLASSES_HABILIDADES (
    ClasseId INT NOT NULL,
    HabilidadeId INT NOT NULL,

    PRIMARY KEY (ClasseId, HabilidadeId),

    FOREIGN KEY (ClasseId) REFERENCES CLASSES(ClasseId),
    FOREIGN KEY (HabilidadeId) REFERENCES HABILIDADES(HabilidadeId)
);
GO

-- Conferir as tabelas criadas
USE RPG;
GO

SELECT name AS NomeDaTabela
FROM sys.tables
ORDER BY name;
GO

-- Conferir os relacionamentos entre as tabelas
SELECT
    OBJECT_NAME(parent_object_id) AS Tabela,
    name AS NomeDaChaveEstrangeira,
    OBJECT_NAME(referenced_object_id) AS TabelaReferenciada
FROM sys.foreign_keys
ORDER BY Tabela;
GO
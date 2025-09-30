CREATE TABLE Estudante (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    matricula VARCHAR(20) UNIQUE NOT NULL,
    curso VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE Fatura (
    id SERIAL PRIMARY KEY,
    id_estudante INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    vencimento DATE NOT NULL,
    status_pagamento VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_estudante) REFERENCES Estudante(id)
);

CREATE TABLE Pagamento (
    id SERIAL PRIMARY KEY,
    id_fatura INT NOT NULL,
    metodo VARCHAR(20) NOT NULL,
    data TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_fatura) REFERENCES Fatura(id)
);

CREATE TABLE Bolsa (
    id SERIAL PRIMARY KEY,
    id_estudante INT NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    percentual INT NOT NULL,
    FOREIGN KEY (id_estudante) REFERENCES Estudante(id)
);

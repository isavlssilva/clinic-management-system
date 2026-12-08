DROP TABLE IF EXISTS Agendamento;
DROP TABLE IF EXISTS Medico;
DROP TABLE IF EXISTS Paciente;
DROP TABLE IF EXISTS Funcionario;

CREATE TABLE Funcionario (
    id INT PRIMARY KEY,
    login VARCHAR(50),
    senha VARCHAR(255)
);

CREATE TABLE Medico (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    especialidade VARCHAR(100),
    crm VARCHAR(20),
    email VARCHAR(100),
    telefone VARCHAR(20)
);

CREATE TABLE Paciente (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    cpf VARCHAR(255),
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_nascimento DATE,
    historico_medico TEXT
);

CREATE TABLE Agendamento (
    id INT PRIMARY KEY,
    data_agendamento TIMESTAMP,
    motivo_consulta VARCHAR(255),
    paciente_id INT,
    medico_id INT,
    FOREIGN KEY (paciente_id) REFERENCES Paciente(id),
    FOREIGN KEY (medico_id) REFERENCES Medico(id)
);

-- Inserção dos 3 registros iniciais obrigatórios por tabela
INSERT INTO Funcionario (id, login, senha) VALUES 
(1, 'admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918'),
(2, 'atendente1', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3'),
(3, 'recepcao', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4');

INSERT INTO Medico (id, nome, especialidade, crm, email, telefone) VALUES 
(1, 'Dra. Ana Costa', 'Clínica Geral', 'CRM-SP 123456', 'ana.costa@clinica.com', '(11) 95555-1010'),
(2, 'Dr. Roberto Lima', 'Cardiologia', 'CRM-SP 654321', 'roberto.lima@clinica.com', '(11) 94444-2020'),
(3, 'Dra. Fernanda Alves', 'Dermatologia', 'CRM-SP 789012', 'fernanda.alves@clinica.com', '(11) 93333-3030');

INSERT INTO Paciente (id, nome, cpf, telefone, email, data_nascimento, historico_medico) VALUES 
(1, 'Carlos Silva', 'cpf_criptografado_001', '(11) 98888-1111', 'carlos@email.com', '1985-04-12', 'Hipertensão leve'),
(2, 'Mariana Souza', 'cpf_criptografado_002', '(11) 97777-2222', 'mariana@email.com', '1992-09-23', 'Alergia a dipirona'),
(3, 'João Pereira', 'cpf_criptografado_003', '(11) 96666-3333', 'joao@email.com', '1978-11-05', 'Sem histórico relevante');

INSERT INTO Agendamento (id, data_agendamento, motivo_consulta, paciente_id, medico_id) VALUES 
(1, '2026-11-25 09:00:00', 'Consulta de rotina', 1, 1),
(2, '2026-11-26 14:30:00', 'Avaliação cardiológica', 2, 2),
(3, '2026-11-27 10:15:00', 'Exame dermatológico', 3, 3);
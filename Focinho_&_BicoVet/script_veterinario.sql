
CREATE DATABASE FocinhoBicoVet;
USE FocinhoBicoVet;

-- Tabela Tutor
CREATE TABLE Tutor (
    idTutor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(20),
    telefone VARCHAR(30),
    endereco VARCHAR(200),
    email VARCHAR(200)
);

-- Tabela Animal
CREATE TABLE Animal (
    idAnimal INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(200) NOT NULL,
    especie VARCHAR(45),
    raca VARCHAR(45),
    sexo VARCHAR(45),
    Tutor_idTutor INT,
    FOREIGN KEY (Tutor_idTutor) REFERENCES Tutor(idTutor)
);

-- Tabela Veterinário
CREATE TABLE Veterinario (
    idVeterinario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(200) NOT NULL,
    CRMV VARCHAR(45),
    telefone VARCHAR(45)
);

-- Tabela Consulta
CREATE TABLE Consulta (
    idConsulta INT PRIMARY KEY AUTO_INCREMENT,
    data DATETIME,
    diagnostico VARCHAR(45),
    observacao VARCHAR(45),
    Animal_idAnimal INT,
    Animal_Tutor_idTutor INT,
    Veterinario_idVeterinario INT,
    FOREIGN KEY (Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela AplicacaoVacina
CREATE TABLE AplicacaoVacina (
    idAplicacaoVacina INT PRIMARY KEY AUTO_INCREMENT,
    data_aplicacao DATETIME,
    dose_1_reforco VARCHAR(45),
    proxima_dose DATETIME,
    Animal_idAnimal INT,
    Animal_Tutor_idTutor INT,
    Veterinario_idVeterinario INT,
    Vacina_idVacina INT,
    FOREIGN KEY (Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Vacina
CREATE TABLE Vacina (
    idVacina INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    intervalo_dias DATE,
    AplicacaoVacina_idAplicacaoVacina INT,
    FOREIGN KEY (AplicacaoVacina_idAplicacaoVacina) REFERENCES AplicacaoVacina(idAplicacaoVacina)
);

-- Tabela Agendamento
CREATE TABLE Agendamento (
    idAgendamento INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME,
    status ENUM('pendente', 'confirmado', 'cancelado'),
    Animal_idAnimal INT,
    Animal_Tutor_idTutor INT,
    Veterinario_idVeterinario INT,
    FOREIGN KEY (Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Prescricao
CREATE TABLE Prescricao (
    idPrescricao INT PRIMARY KEY AUTO_INCREMENT,
    medicamento VARCHAR(45),
    dosagem VARCHAR(45),
    instrucoes VARCHAR(200),
    Consulta_idConsulta INT,
    Consulta_Animal_idAnimal INT,
    Consulta_Animal_Tutor_idTutor INT,
    Consulta_Veterinario_idVeterinario INT,
    FOREIGN KEY (Consulta_idConsulta) REFERENCES Consulta(idConsulta),
    FOREIGN KEY (Consulta_Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Consulta_Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Consulta_Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Especialidade
CREATE TABLE Especialidade (
    idEspecialidade INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45)
);

-- Tabela Procedimento
CREATE TABLE Procedimento (
    idProcedimento INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(200),
    descricao VARCHAR(45),
    valor VARCHAR(45),
    Consulta_idConsulta INT,
    Consulta_Animal_idAnimal INT,
    Consulta_Animal_Tutor_idTutor INT,
    Consulta_Veterinario_idVeterinario INT,
    FOREIGN KEY (Consulta_idConsulta) REFERENCES Consulta(idConsulta),
    FOREIGN KEY (Consulta_Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Consulta_Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Consulta_Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Exame
CREATE TABLE Exame (
    idExame INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(45),
    descricao VARCHAR(45),
    valor VARCHAR(45),
    Consulta_idConsulta INT,
    Consulta_Animal_idAnimal INT,
    Consulta_Animal_Tutor_idTutor INT,
    Consulta_Veterinario_idVeterinario INT,
    FOREIGN KEY (Consulta_idConsulta) REFERENCES Consulta(idConsulta),
    FOREIGN KEY (Consulta_Animal_idAnimal) REFERENCES Animal(idAnimal),
    FOREIGN KEY (Consulta_Animal_Tutor_idTutor) REFERENCES Tutor(idTutor),
    FOREIGN KEY (Consulta_Veterinario_idVeterinario) REFERENCES Veterinario(idVeterinario)
);

-- Tabela Fatura
CREATE TABLE Fatura (
    idFatura INT PRIMARY KEY AUTO_INCREMENT,
    data_emissao DATE,
    valor_total DECIMAL(10,2),
    Tutor_idTutor INT,
    FOREIGN KEY (Tutor_idTutor) REFERENCES Tutor(idTutor)
);

-- Tabela Pagamento
CREATE TABLE Pagamento (
    idPagamento INT PRIMARY KEY AUTO_INCREMENT,
    data_pagamento VARCHAR(45),
    valor DECIMAL(10,2),
    tipo ENUM('dinheiro','cartao','pix'),
    Fatura_idFatura INT,
    Fatura_Tutor_idTutor INT,
    FOREIGN KEY (Fatura_idFatura) REFERENCES Fatura(idFatura),
    FOREIGN KEY (Fatura_Tutor_idTutor) REFERENCES Tutor(idTutor)
);

USE FocinhoBicoVet;

-- TABELA TUTOR
INSERT INTO Tutor (nome, cpf, telefone, endereco, email) VALUES
('Carlos Pereira', '123.456.789-00', '(12) 98888-2233', 'Rua das Flores, 45', 'carlos.p@gmail.com'),
('Maria Souza', '987.654.321-00', '(12) 98777-1122', 'Av. Brasil, 101', 'maria.souza@gmail.com'),
('João Almeida', '111.222.333-44', '(12) 98666-3344', 'Rua João XXIII, 99', 'joao.almeida@hotmail.com'),
('Ana Ribeiro', '222.333.444-55', '(12) 98555-6677', 'Rua Bela Vista, 123', 'ana.rib@gmail.com'),
('Luiz Martins', '333.444.555-66', '(12) 98444-7788', 'Rua Rio Negro, 58', 'luiz.martins@gmail.com'),
('Patrícia Lima', '444.555.666-77', '(12) 98333-8899', 'Av. Central, 404', 'pat.lima@yahoo.com'),
('Bruno Oliveira', '555.666.777-88', '(12) 98222-7788', 'Rua dos Ipês, 10', 'bruno.oli@gmail.com'),
('Fernanda Costa', '666.777.888-99', '(12) 98111-5566', 'Rua da Praia, 12', 'fer.costa@gmail.com'),
('Ricardo Santos', '777.888.999-00', '(12) 98000-3344', 'Av. das Nações, 200', 'ricardo.s@gmail.com'),
('Juliana Farias', '888.999.000-11', '(12) 97988-4455', 'Rua Palmeiras, 85', 'juliana.f@gmail.com'),
('Gabriel Mendes', '999.000.111-22', '(12) 97877-2233', 'Rua São Paulo, 300', 'gabriel.m@gmail.com'),
('Camila Torres', '000.111.222-33', '(12) 97766-7788', 'Rua Esperança, 17', 'camila.t@gmail.com'),
('Eduardo Rocha', '111.333.555-77', '(12) 97655-8899', 'Rua Jardim América, 90', 'eduardo.r@gmail.com'),
('Tatiane Lopes', '222.444.666-88', '(12) 97544-9900', 'Av. Getúlio Vargas, 77', 'tatiane.l@gmail.com'),
('Felipe Araújo', '333.555.777-99', '(12) 97433-1100', 'Rua Morumbi, 25', 'felipe.a@gmail.com');


-- TABELA VETERINARIO
INSERT INTO Veterinario (nome, CRMV, telefone) VALUES
('Dr. Rafael Monteiro', 'SP12345', '(12) 98877-5566'),
('Dra. Lívia Castro', 'SP23456', '(12) 98766-4455'),
('Dr. Henrique Silva', 'SP34567', '(12) 98655-3344'),
('Dra. Paula Moura', 'SP45678', '(12) 98544-2233'),
('Dr. Rodrigo Nunes', 'SP56789', '(12) 98433-1122'),
('Dra. Beatriz Ramos', 'SP67890', '(12) 98322-0011'),
('Dr. André Tavares', 'SP78901', '(12) 98211-8899'),
('Dra. Helena Souza', 'SP89012', '(12) 98100-7788'),
('Dr. Gustavo Almeida', 'SP90123', '(12) 98099-6677'),
('Dra. Bianca Freitas', 'SP01234', '(12) 97988-5566'),
('Dr. Vitor Campos', 'SP13579', '(12) 97877-4455'),
('Dra. Marina Rocha', 'SP24680', '(12) 97766-3344'),
('Dr. Caio Luz', 'SP35791', '(12) 97655-2233'),
('Dra. Renata Torres', 'SP46802', '(12) 97544-1122'),
('Dr. Pedro Silva', 'SP57913', '(12) 97433-0011');


-- TABELA ANIMAL
INSERT INTO Animal (nome, especie, raca, sexo, Tutor_idTutor) VALUES
('Rex', 'Cachorro', 'Labrador', 'Macho', 1),
('Mimi', 'Gato', 'Siamês', 'Fêmea', 2),
('Thor', 'Cachorro', 'Pastor Alemão', 'Macho', 3),
('Luna', 'Gato', 'Persa', 'Fêmea', 4),
('Bidu', 'Cachorro', 'Poodle', 'Macho', 5),
('Nina', 'Cachorro', 'Golden Retriever', 'Fêmea', 6),
('Tico', 'Pássaro', 'Calopsita', 'Macho', 7),
('Mel', 'Cachorro', 'Beagle', 'Fêmea', 8),
('Bob', 'Cachorro', 'Bulldog', 'Macho', 9),
('Frajola', 'Gato', 'Vira-lata', 'Macho', 10),
('Lili', 'Gato', 'Angorá', 'Fêmea', 11),
('Tobias', 'Cachorro', 'Husky Siberiano', 'Macho', 12),
('Amora', 'Gato', 'Maine Coon', 'Fêmea', 13),
('Spike', 'Cachorro', 'Rottweiler', 'Macho', 14),
('Dora', 'Cachorro', 'Shih Tzu', 'Fêmea', 15);

-- TABELA VACINA
INSERT INTO Vacina (nome, intervalo_dias) VALUES
('Antirrábica', '2025-01-01'),
('V10', '2025-02-01'),
('V4', '2025-03-01'),
('Leptospirose', '2025-04-01'),
('Gripe Canina', '2025-05-01'),
('Giárdia', '2025-06-01'),
('Panleucopenia', '2025-07-01'),
('Leucemia Felina', '2025-08-01'),
('Clamidiose', '2025-09-01'),
('Tríplice Felina', '2025-10-01'),
('Tosse dos Canis', '2025-11-01'),
('Corona Felina', '2025-12-01'),
('Raiva', '2026-01-01'),
('Hepatite Infecciosa', '2026-02-01'),
('Parvovirose', '2026-03-01');


-- TABELA CONSULTA
INSERT INTO Consulta (data, diagnostico, observacao, Animal_idAnimal, Animal_Tutor_idTutor, Veterinario_idVeterinario) VALUES
('2024-10-01 10:00:00', 'Otite', 'Receitou antibiótico', 1, 1, 1),
('2024-10-02 09:30:00', 'Virose felina', 'Receitou repouso', 2, 2, 2),
('2024-10-03 14:00:00', 'Vacinação anual', 'Animal saudável', 3, 3, 3),
('2024-10-04 15:00:00', 'Diarreia', 'Receitou dieta leve', 4, 4, 4),
('2024-10-05 08:30:00', 'Alergia', 'Aplicado antialérgico', 5, 5, 5),
('2024-10-06 10:15:00', 'Check-up', 'Sem alterações', 6, 6, 6),
('2024-10-07 11:00:00', 'Vacina raiva', 'Aplicado reforço', 7, 7, 7),
('2024-10-08 13:00:00', 'Otite', 'Repetiu antibiótico', 8, 8, 8),
('2024-10-09 09:45:00', 'Vômito', 'Mudança de ração', 9, 9, 9),
('2024-10-10 16:00:00', 'Vermifugação', 'Dose reforçada', 10, 10, 10),
('2024-10-11 08:00:00', 'Pulgas', 'Aplicado antipulgas', 11, 11, 11),
('2024-10-12 12:00:00', 'Consulta de rotina', 'Tudo certo', 12, 12, 12),
('2024-10-13 14:30:00', 'Gengivite', 'Tratamento dentário', 13, 13, 13),
('2024-10-14 15:30:00', 'Vacina', 'Reforço anual', 14, 14, 14),
('2024-10-15 17:00:00', 'Tosse', 'Receitou xarope', 15, 15, 15);


-- TABELA ESPECIALIDADE
INSERT INTO Especialidade (nome) VALUES
('Clínica Geral'),
('Cirurgia'),
('Dermatologia'),
('Oftalmologia'),
('Ortopedia'),
('Odontologia'),
('Cardiologia'),
('Anestesiologia'),
('Radiologia'),
('Neurologia'),
('Comportamental'),
('Nutrição Animal'),
('Patologia'),
('Oncologia'),
('Fisioterapia');


-- TABELA AGENDAMENTO
INSERT INTO Agendamento (data_hora, status, Animal_idAnimal, Animal_Tutor_idTutor, Veterinario_idVeterinario) VALUES
('2024-09-10 09:00:00', 'confirmado', 1, 1, 1),
('2024-09-11 10:00:00', 'pendente', 2, 2, 2),
('2024-09-12 11:00:00', 'cancelado', 3, 3, 3),
('2024-09-13 14:00:00', 'confirmado', 4, 4, 4),
('2024-09-14 15:00:00', 'confirmado', 5, 5, 5),
('2024-09-15 08:00:00', 'pendente', 6, 6, 6),
('2024-09-16 09:30:00', 'confirmado', 7, 7, 7),
('2024-09-17 10:30:00', 'confirmado', 8, 8, 8),
('2024-09-18 11:30:00', 'pendente', 9, 9, 9),
('2024-09-19 12:00:00', 'cancelado', 10, 10, 10),
('2024-09-20 14:30:00', 'confirmado', 11, 11, 11),
('2024-09-21 15:30:00', 'confirmado', 12, 12, 12),
('2024-09-22 16:30:00', 'pendente', 13, 13, 13),
('2024-09-23 17:00:00', 'cancelado', 14, 14, 14),
('2024-09-24 18:00:00', 'confirmado', 15, 15, 15);


-- TABELA APLICACAO_VACINA
INSERT INTO AplicacaoVacina (data_aplicacao, dose_1_reforco, proxima_dose, Animal_idAnimal, Animal_Tutor_idTutor, Veterinario_idVeterinario, Vacina_idVacina) VALUES
('2024-08-01 09:00:00', '1ª Dose', '2024-09-01 09:00:00', 1, 1, 1, 1),
('2024-08-02 10:00:00', '1ª Dose', '2024-09-02 10:00:00', 2, 2, 2, 2),
('2024-08-03 11:00:00', 'Reforço', '2024-09-03 11:00:00', 3, 3, 3, 3),
('2024-08-04 12:00:00', '1ª Dose', '2024-09-04 12:00:00', 4, 4, 4, 4),
('2024-08-05 13:00:00', 'Reforço', '2024-09-05 13:00:00', 5, 5, 5, 5),
('2024-08-06 14:00:00', '1ª Dose', '2024-09-06 14:00:00', 6, 6, 6, 6),
('2024-08-07 15:00:00', '1ª Dose', '2024-09-07 15:00:00', 7, 7, 7, 7),
('2024-08-08 16:00:00', 'Reforço', '2024-09-08 16:00:00', 8, 8, 8, 8),
('2024-08-09 17:00:00', '1ª Dose', '2024-09-09 17:00:00', 9, 9, 9, 9),
('2024-08-10 18:00:00', 'Reforço', '2024-09-10 18:00:00', 10, 10, 10, 10),
('2024-08-11 09:00:00', '1ª Dose', '2024-09-11 09:00:00', 11, 11, 11, 11),
('2024-08-12 10:00:00', 'Reforço', '2024-09-12 10:00:00', 12, 12, 12, 12),
('2024-08-13 11:00:00', '1ª Dose', '2024-09-13 11:00:00', 13, 13, 13, 13),
('2024-08-14 12:00:00', '1ª Dose', '2024-09-14 12:00:00', 14, 14, 14, 14),
('2024-08-15 13:00:00', 'Reforço', '2024-09-15 13:00:00', 15, 15, 15, 15);


-- TABELA PRESCRICAO
INSERT INTO Prescricao (medicamento, dosagem, instrucoes, Consulta_idConsulta, Consulta_Animal_idAnimal, Consulta_Animal_Tutor_idTutor, Consulta_Veterinario_idVeterinario) VALUES
('Amoxicilina', '1 comprimido/dia', 'Durante 7 dias', 1, 1, 1, 1),
('Dipirona', '5 gotas', 'De 8 em 8 horas', 2, 2, 2, 2),
('Antibiótico X', '1 ml', 'Aplicar IM', 3, 3, 3, 3),
('Omeprazol Pet', '1 cápsula', 'Antes da refeição', 4, 4, 4, 4),
('Prednisona', '1/2 comprimido', 'Durante 3 dias', 5, 5, 5, 5),
('Ração Gastro', '-', 'Substituir dieta', 6, 6, 6, 6),
('Vermífugo', '-', 'Aplicar reforço em 15 dias', 7, 7, 7, 7),
('Antialérgico', '-', '1 dose/dia', 8, 8, 8, 8),
('Xarope Canino', '2ml', 'De 12 em 12 horas', 9, 9, 9, 9),
('Colírio', '2 gotas', 'De 6 em 6 horas', 10, 10, 10, 10),
('Pomada', '-', 'Aplicar na lesão', 11, 11, 11, 11),
('Suplemento', '5ml', 'De 12 em 12 horas', 12, 12, 12, 12),
('Antipulgas', '-', 'Aplicar na pele', 13, 13, 13, 13),
('Vitaminas', '1 cápsula', 'Diária', 14, 14, 14, 14),
('Calmante', '2 gotas', 'Antes de dormir', 15, 15, 15, 15);


ALTER TABLE Animal ADD COLUMN data_nascimento DATE;

UPDATE Consulta SET data = '2025-02-10 10:30:00' WHERE Animal_idAnimal = 1;

SELECT * FROM Animal;
SELECT * FROM Veterinario;
SELECT * FROM Consulta;



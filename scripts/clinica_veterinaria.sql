DROP DATABASE IF EXISTS clinica_veterinaria;
CREATE DATABASE clinica_veterinaria CHARACTER SET utf8mb4;
USE clinica_veterinaria;

CREATE TABLE proprietario (
    id_proprietario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    rua VARCHAR(100) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    complemento VARCHAR(50),
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep VARCHAR(10) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE animal (
    id_animal INT AUTO_INCREMENT PRIMARY KEY,
    id_proprietario INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    especie VARCHAR(30) NOT NULL,
    raca VARCHAR(50) NOT NULL,
    sexo ENUM('M', 'F') NOT NULL,
    data_nascimento DATE NOT NULL,
    caracteristicas VARCHAR(255),
    microchip VARCHAR(50) UNIQUE,
    CONSTRAINT fk_animal_proprietario FOREIGN KEY (id_proprietario) 
        REFERENCES proprietario(id_proprietario) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE especializacao (
    id_especializacao INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE veterinario (
    id_veterinario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    crmv VARCHAR(20) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE veterinario_especializacao (
    id_veterinario INT NOT NULL,
    id_especializacao INT NOT NULL,
    PRIMARY KEY (id_veterinario, id_especializacao),
    CONSTRAINT fk_vetesp_veterinario FOREIGN KEY (id_veterinario) 
        REFERENCES veterinario(id_veterinario) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    CONSTRAINT fk_vetesp_especializacao FOREIGN KEY (id_especializacao) 
        REFERENCES especializacao(id_especializacao) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE consulta (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_animal INT NOT NULL,
    id_veterinario INT NOT NULL,
    data_hora DATETIME NOT NULL,
    peso DECIMAL(5,2) NOT NULL,
    temperatura DECIMAL(4,1) NOT NULL,
    queixa_principal VARCHAR(500) NOT NULL,
    diagnostico VARCHAR(500) NOT NULL,
    observacoes VARCHAR(500),
    valor DECIMAL(10,2) NOT NULL,
    status_pagamento ENUM('PAGO', 'PENDENTE') NOT NULL DEFAULT 'PENDENTE',
    CHECK (peso > 0),
    CHECK (temperatura > 0),
    CHECK (valor >= 0),
    CONSTRAINT fk_consulta_animal FOREIGN KEY (id_animal) 
        REFERENCES animal(id_animal) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    CONSTRAINT fk_consulta_veterinario FOREIGN KEY (id_veterinario) 
        REFERENCES veterinario(id_veterinario) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE prescricao (
    id_prescricao INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT NOT NULL UNIQUE,
    data_emissao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    observacoes VARCHAR(500),
    CONSTRAINT fk_prescricao_consulta FOREIGN KEY (id_consulta) 
        REFERENCES consulta(id_consulta) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE item_prescricao (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_prescricao INT NOT NULL,
    medicamento VARCHAR(100) NOT NULL,
    dosagem VARCHAR(50) NOT NULL,
    frequencia VARCHAR(50) NOT NULL,
    duracao VARCHAR(50) NOT NULL,
    via_administracao VARCHAR(30) NOT NULL,
    observacoes VARCHAR(255),
    CONSTRAINT fk_item_prescricao FOREIGN KEY (id_prescricao) 
        REFERENCES prescricao(id_prescricao) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE vacina (
    id_vacina INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    fabricante VARCHAR(100) NOT NULL,
    doencas_prevenidas VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE vacinacao (
    id_vacinacao INT AUTO_INCREMENT PRIMARY KEY,
    id_animal INT NOT NULL,
    id_vacina INT NOT NULL,
    id_veterinario INT NOT NULL,
    data_aplicacao DATE NOT NULL,
    lote VARCHAR(30) NOT NULL,
    dose VARCHAR(30) NOT NULL,
    data_reforco DATE NOT NULL,
    CONSTRAINT fk_vacinacao_animal FOREIGN KEY (id_animal) 
        REFERENCES animal(id_animal) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    CONSTRAINT fk_vacinacao_vacina FOREIGN KEY (id_vacina) 
        REFERENCES vacina(id_vacina) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    CONSTRAINT fk_vacinacao_veterinario FOREIGN KEY (id_veterinario) 
        REFERENCES veterinario(id_veterinario) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE exame (
    id_exame INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT NOT NULL,
    tipo_exame VARCHAR(100) NOT NULL,
    laboratorio VARCHAR(100) NOT NULL,
    data_solicitacao DATE NOT NULL,
    data_resultado DATE,
    resultado VARCHAR(500),
    CONSTRAINT fk_exame_consulta FOREIGN KEY (id_consulta) 
        REFERENCES consulta(id_consulta) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE internacao (
    id_internacao INT AUTO_INCREMENT PRIMARY KEY,
    id_animal INT NOT NULL,
    id_veterinario INT NOT NULL,
    id_consulta INT,
    motivo VARCHAR(255) NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL,
    data_entrada DATETIME NOT NULL,
    data_saida DATETIME,
    observacoes VARCHAR(500),
    CHECK (valor_diaria > 0),
    CONSTRAINT fk_internacao_animal FOREIGN KEY (id_animal) 
        REFERENCES animal(id_animal) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    CONSTRAINT fk_internacao_veterinario FOREIGN KEY (id_veterinario) 
        REFERENCES veterinario(id_veterinario) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    CONSTRAINT fk_internacao_consulta FOREIGN KEY (id_consulta) 
        REFERENCES consulta(id_consulta) 
        ON DELETE SET NULL 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO proprietario (nome, cpf, telefone, email, rua, numero, complemento, bairro, cidade, estado, cep) VALUES
('Carlos Alberto Silva', '111.222.333-44', '(11) 98765-4321', 'carlos.silva@email.com', 'Rua das Flores', '120', 'Apto 12', 'Jardim Primavera', 'Campinas', 'SP', '13010-000'),
('Mariana Souza Lima', '222.333.444-55', '(19) 99123-4567', 'mariana.lima@email.com', 'Avenida Brasil', '450', NULL, 'Centro', 'Campinas', 'SP', '13020-000'),
('Fernando Costa Neto', '333.444.555-66', '(19) 98877-6655', 'fernando.costa@email.com', 'Rua dos Jacarandas', '88', 'Casa 2', 'Vila Nova', 'Campinas', 'SP', '13030-000'),
('Beatriz Helena Ramos', '444.555.666-77', '(19) 97766-5544', 'beatriz.ramos@email.com', 'Rua Barao de Maua', '1025', NULL, 'Botafogo', 'Campinas', 'SP', '13040-000'),
('Juliana Prado Guimaraes', '555.666.777-88', '(19) 99888-1122', 'juliana.prado@email.com', 'Alameda dos Ipes', '33', NULL, 'Taquaral', 'Campinas', 'SP', '13050-000'),
('Rodrigo Mendes Alencar', '666.777.888-99', '(19) 98111-2233', 'rodrigo.mendes@email.com', 'Rua Sao Paulo', '512', 'Bloco B', 'Cambui', 'Campinas', 'SP', '13060-000');

INSERT INTO animal (id_proprietario, nome, especie, raca, sexo, data_nascimento, caracteristicas, microchip) VALUES
(1, 'Thor', 'Cao', 'Golden Retriever', 'M', '2021-04-10', 'Pelagem dourada, mancha branca no peito', '981098102345678'),
(1, 'Luna', 'Gato', 'Siames', 'F', '2022-08-15', 'Extremidades escuras e olhos azuis', '981098109876543'),
(2, 'Bob', 'Cao', 'Bulldog Frances', 'M', '2020-11-05', 'Porte pequeno, pelagem tigrada', '981098104561234'),
(3, 'Mel', 'Cao', 'Poodle', 'F', '2019-02-20', 'Pelagem branca encaracolada', NULL),
(4, 'Pipoca', 'Ave', 'Calopsita', 'M', '2023-01-12', 'Amarela com bochechas laranjas', NULL),
(4, 'Mimi', 'Gato', 'Persa', 'F', '2021-09-30', 'Cinza de pelo longo', '981098106543219'),
(5, 'Rex', 'Cao', 'Pastor Alemao', 'M', '2020-06-18', 'Grande porte, capa preta', '981098107890123'),
(6, 'Fred', 'Cao', 'SRD', 'M', '2024-03-01', 'Caramelo porte medio', NULL);

INSERT INTO especializacao (nome) VALUES
('Clinica Geral'),
('Cirurgia Veterinaria'),
('Dermatologia'),
('Ortopedia'),
('Oftalmologia'),
('Animais Silvestres');

INSERT INTO veterinario (nome, crmv, telefone, email, ativo) VALUES
('Dr. Roberto Albuquerque', 'CRMV-SP 12345', '(19) 99111-0001', 'roberto.vet@vidapet.com.br', TRUE),
('Dra. Camila Vasconcelos', 'CRMV-SP 23456', '(19) 99222-0002', 'camila.vet@vidapet.com.br', TRUE),
('Dr. Marcos Vinicius Paiva', 'CRMV-SP 34567', '(19) 99333-0003', 'marcos.vet@vidapet.com.br', TRUE),
('Dra. Larissa Toledo', 'CRMV-SP 45678', '(19) 99444-0004', 'larissa.toledo@vidapet.com.br', FALSE),
('Dra. Fernanda Prado', 'CRMV-SP 56789', '(19) 99555-0005', 'fernanda.vet@vidapet.com.br', TRUE);

INSERT INTO veterinario_especializacao (id_veterinario, id_especializacao) VALUES
(1, 1), -- Dr. Roberto: Clinica Geral
(1, 2), -- Dr. Roberto: Cirurgia
(2, 1), -- Dra. Camila: Clinica Geral
(2, 3), -- Dra. Camila: Dermatologia
(2, 5), -- Dra. Camila: Oftalmo
(3, 1), -- Dr. Marcos: Clinica Geral
(3, 4), -- Dr. Marcos: Ortopedia
(5, 2), -- Dra. Fernanda: Cirurgia
(5, 6); -- Dra. Fernanda: Silvestres

INSERT INTO consulta (id_animal, id_veterinario, data_hora, peso, temperatura, queixa_principal, diagnostico, observacoes, valor, status_pagamento) VALUES
(1, 1, '2026-10-05 09:30:00', 32.50, 38.6, 'Dor na pata traseira direita', 'Entorse leve', 'Repouso e anti-inflamatorio', 180.00, 'PAGO'),
(2, 2, '2026-10-08 14:00:00', 4.20, 39.1, 'Coceira forte nas orelhas', 'Sarna de ouvido', 'Feita limpeza de ouvido', 150.00, 'PAGO'),
(3, 3, '2026-10-12 11:15:00', 12.80, 38.8, 'Dificuldade para pular e dor', 'Suspeita de displasia', 'Pedido raio-x para confirmar', 200.00, 'PENDENTE'),
(4, 1, '2026-10-18 16:30:00', 5.60, 38.4, 'Tosse seca e engasgando', 'Traqueite leve', 'Passado xarope', 160.00, 'PAGO'),
(5, 2, '2026-10-22 10:00:00', 0.09, 41.2, 'Apatia e penas arrepiadas', 'Infeccao respiratoria', 'Ave em local aquecido com antibiotico', 140.00, 'PENDENTE'),
(6, 2, '2026-10-25 15:45:00', 3.80, 38.5, 'Check-up e vacina', 'Animal saudavel', 'Tudo normal nos exames fisicos', 150.00, 'PAGO'),
(7, 3, '2026-11-02 08:30:00', 38.00, 39.8, 'Vomitando apos engolir brinquedo', 'Gastrite e suspeita de obstrucao', 'Internado para ultrassom', 220.00, 'PAGO'),
(1, 1, '2026-11-06 17:00:00', 32.80, 38.5, 'Retorno da pata', 'Recuperado da entorse', 'Alta medica', 100.00, 'PENDENTE');

INSERT INTO prescricao (id_consulta, data_emissao, observacoes) VALUES
(1, '2026-10-05 10:15:00', 'Repouso de 7 dias, nao deixar subir escada'),
(2, '2026-10-08 14:40:00', 'Limpar bem a orelha antes do remedio'),
(3, '2026-10-12 11:55:00', 'Tomar apos as refeicoes'),
(4, '2026-10-18 17:00:00', 'Nao passear no frio'),
(5, '2026-10-22 10:30:00', 'Trocar a agua do pote todo dia'),
(7, '2026-11-02 09:10:00', 'Deixar em jejum por 12 horas');

INSERT INTO item_prescricao (id_prescricao, medicamento, dosagem, frequencia, duracao, via_administracao, observacoes) VALUES
(1, 'Meloxicam 2mg', '1 comp', 'A cada 24h', '5 dias', 'Oral', 'Junto com a comida'),
(1, 'Dipirona Gotas', '15 gotas', 'A cada 8h', '3 dias', 'Oral', 'Se tiver dor'),
(2, 'Otodem Plus', '4 gotas em cada orelha', 'A cada 12h', '10 dias', 'Topica', 'Massagear apos passar'),
(3, 'Meloxicam 1mg', '1 comp', 'A cada 24h', '7 dias', 'Oral', 'Usar protetor estomacal'),
(3, 'Condroton 500mg', '1 capsula', 'A cada 12h', '60 dias', 'Oral', 'Para as articulacoes'),
(4, 'Xarope Acebrofilina', '2,5 ml', 'A cada 12h', '5 dias', 'Oral', 'Agitar antes'),
(5, 'Enrofloxacina Gotas', '2 gotas na agua', 'A cada 24h', '7 dias', 'Oral', 'Dar na seringa'),
(6, 'Omeprazol Injetavel', '1 ampola', 'A cada 24h', '3 dias', 'Intravenosa', 'Aplicar na internacao');

INSERT INTO vacina (nome, fabricante, doencas_prevenidas) VALUES
('Vacina V10 Canina', 'Zoetis', 'Cinomose, Parvovirose, Hepatite e Leptospirose'),
('Vacina Antirrabica', 'MSD Saude Animal', 'Raiva em caes e gatos'),
('Vacina Triplice Felina', 'Boehringer Ingelheim', 'Panleucopenia, Rinotraqueite e Calicivirose'),
('Vacina Giardiose', 'Zoetis', 'Giardia lamblia'),
('Vacina Tosse dos Canis', 'MSD Saude Animal', 'Gripe canina');

INSERT INTO vacinacao (id_animal, id_vacina, id_veterinario, data_aplicacao, lote, dose, data_reforco) VALUES
(1, 1, 1, '2025-09-10', 'V10-8841', 'Reforco Anual', '2026-09-10'), -- Vencida
(1, 2, 1, '2025-09-10', 'RAB-4412', 'Reforco Anual', '2026-09-10'), -- Vencida
(2, 3, 2, '2025-10-01', 'TRI-9002', 'Dose Anual', '2026-10-01'),    -- Vencida
(3, 1, 3, '2026-02-15', 'V10-9120', 'Reforco Anual', '2027-02-15'), -- Em dia
(3, 2, 3, '2026-02-15', 'RAB-5531', 'Reforco Anual', '2027-02-15'), -- Em dia
(4, 1, 1, '2026-03-20', 'V10-9330', 'Reforco Anual', '2027-03-20'), -- Em dia
(6, 3, 2, '2026-04-11', 'TRI-9115', 'Reforco Anual', '2027-04-11'), -- Em dia
(7, 1, 3, '2026-01-05', 'V10-8700', 'Reforco Anual', '2027-01-05'); -- Em dia

INSERT INTO exame (id_consulta, tipo_exame, laboratorio, data_solicitacao, data_resultado, resultado) VALUES
(1, 'Raio-X da Pata', 'DiagPet', '2026-10-05', '2026-10-06', 'Sem fraturas osseas visiveis'),
(2, 'Raspado de Pele', 'LabVet', '2026-10-08', '2026-10-09', 'Presenca de acaros moderada'),
(3, 'Raio-X Quadril', 'DiagPet', '2026-10-12', NULL, NULL), -- Pendente de resultado
(5, 'Exame Parasitario Ave', 'Centro Silvestres', '2026-10-22', NULL, NULL), -- Pendente de resultado
(7, 'Ultrassom Abdominal', 'DiagPet', '2026-11-02', '2026-11-02', 'Corpo estranho no estomago'),
(7, 'Hemograma Completo', 'LabVet', '2026-11-02', '2026-11-03', 'Leucocitos levemente alterados');

INSERT INTO internacao (id_animal, id_veterinario, id_consulta, motivo, valor_diaria, data_entrada, data_saida, observacoes) VALUES
(1, 1, 1, 'Recuperacao pos sedacao do raio-x', 120.00, '2026-10-05 10:30:00', '2026-10-06 18:00:00', 'Acordou bem e sem dores'),
(4, 1, 4, 'Oxigenio por cansaco', 150.00, '2026-10-18 17:30:00', '2026-10-19 12:00:00', 'Respiracao voltou ao normal'),
(5, 2, 5, 'Suporte com soro e calor para ave', 110.00, '2026-10-22 11:00:00', '2026-10-24 16:00:00', 'Voltou a comer sozinha'),
(7, 3, 7, 'Observacao de corpo estranho no estomago', 250.00, '2026-11-02 09:30:00', NULL, 'Em jejum e tomando soro na veia'), -- Em andamento
(3, 3, NULL, 'Urgencia: queda do sofa com dor forte', 180.00, '2026-11-08 14:00:00', NULL, 'Veio direto para internacao sem consulta'); -- Em andamento sem consulta

INSERT INTO especializacao (nome) VALUES ('Cardiologia');
SELECT * FROM especializacao WHERE nome = 'Cardiologia';
UPDATE especializacao SET nome = 'Cardiologia Veterinaria' WHERE nome = 'Cardiologia';
DELETE FROM especializacao WHERE nome = 'Cardiologia Veterinaria';

INSERT INTO vacina (nome, fabricante, doencas_prevenidas) VALUES ('Vacina Leishmaniose', 'Ceva', 'Leishmaniose visceral');
SELECT * FROM vacina WHERE nome = 'Vacina Leishmaniose';
UPDATE vacina SET fabricante = 'Ceva Saude' WHERE nome = 'Vacina Leishmaniose';
DELETE FROM vacina WHERE nome = 'Vacina Leishmaniose';

INSERT INTO proprietario (nome, cpf, telefone, email, rua, numero, bairro, cidade, estado, cep)
VALUES ('Camila Ribeiro', '777.888.999-00', '(19) 99888-7766', 'camila.ribeiro@email.com', 'Rua das Acacias', '15', 'Centro', 'Campinas', 'SP', '13010-050');
SELECT * FROM proprietario WHERE cpf = '777.888.999-00';
UPDATE proprietario SET telefone = '(19) 99888-0011' WHERE cpf = '777.888.999-00';

DELETE FROM proprietario WHERE cpf = '777.888.999-00';

SELECT 
    p.nome AS dono,
    p.telefone,
    a.nome AS animal,
    a.especie,
    a.raca,
    a.sexo,
    a.data_nascimento,
    a.microchip
FROM animal a
INNER JOIN proprietario p ON a.id_proprietario = p.id_proprietario
WHERE p.cpf = '111.222.333-44'
ORDER BY a.nome;

SELECT 
    a.nome AS animal,
    c.data_hora,
    v.nome AS veterinario,
    v.crmv,
    c.peso,
    c.temperatura,
    c.queixa_principal,
    c.diagnostico,
    c.valor,
    c.status_pagamento
FROM consulta c
INNER JOIN animal a ON c.id_animal = a.id_animal
INNER JOIN veterinario v ON c.id_veterinario = v.id_veterinario
WHERE a.id_animal = 1
ORDER BY c.data_hora ASC;

SELECT 
    a.nome AS animal,
    a.especie,
    p.nome AS dono,
    p.telefone,
    vc.nome AS vacina,
    v.dose,
    v.data_reforco,
    DATEDIFF(CURDATE(), v.data_reforco) AS dias_atraso
FROM vacinacao v
INNER JOIN animal a ON v.id_animal = a.id_animal
INNER JOIN proprietario p ON a.id_proprietario = p.id_proprietario
INNER JOIN vacina vc ON v.id_vacina = vc.id_vacina
WHERE v.data_reforco < CURDATE()
ORDER BY dias_atraso DESC;

SELECT 
    v.nome AS veterinario,
    v.crmv,
    COUNT(c.id_consulta) AS total_consultas,
    SUM(c.valor) AS valor_total
FROM veterinario v
INNER JOIN consulta c ON v.id_veterinario = c.id_veterinario
WHERE c.data_hora BETWEEN '2026-10-01' AND '2026-11-30 23:59:59'
GROUP BY v.id_veterinario, v.nome, v.crmv
HAVING COUNT(c.id_consulta) >= 1
ORDER BY total_consultas DESC;

SELECT 
    p.nome AS dono,
    p.telefone,
    COUNT(c.id_consulta) AS consultas_em_aberto,
    SUM(c.valor) AS valor_pendente
FROM consulta c
INNER JOIN animal a ON c.id_animal = a.id_animal
INNER JOIN proprietario p ON a.id_proprietario = p.id_proprietario
WHERE c.status_pagamento = 'PENDENTE'
GROUP BY p.id_proprietario, p.nome, p.telefone
HAVING SUM(c.valor) > 0
ORDER BY valor_pendente DESC;

SELECT 
    a.nome AS animal,
    a.especie,
    p.nome AS dono,
    p.telefone,
    v.nome AS veterinario,
    i.motivo,
    i.data_entrada,
    DATEDIFF(CURDATE(), i.data_entrada) AS dias_internado,
    i.valor_diaria,
    (DATEDIFF(CURDATE(), i.data_entrada) * i.valor_diaria) AS total_ate_hoje
FROM internacao i
INNER JOIN animal a ON i.id_animal = a.id_animal
INNER JOIN proprietario p ON a.id_proprietario = p.id_proprietario
INNER JOIN veterinario v ON i.id_veterinario = v.id_veterinario
WHERE i.data_saida IS NULL
ORDER BY i.data_entrada ASC;

SELECT 
    ip.medicamento,
    COUNT(ip.id_item) AS total_receitado
FROM item_prescricao ip
INNER JOIN prescricao p ON ip.id_prescricao = p.id_prescricao
GROUP BY ip.medicamento
HAVING COUNT(ip.id_item) >= 1
ORDER BY total_receitado DESC;

SELECT 
    a.id_animal,
    a.nome AS animal,
    a.especie,
    a.raca,
    p.nome AS dono,
    p.telefone
FROM animal a
INNER JOIN proprietario p ON a.id_proprietario = p.id_proprietario
WHERE a.id_animal NOT IN (
    SELECT DISTINCT v.id_animal 
    FROM vacinacao v
)
ORDER BY a.nome ASC;

SELECT 
    e.tipo_exame,
    e.laboratorio,
    e.data_solicitacao,
    a.nome AS animal,
    p.nome AS dono,
    v.nome AS veterinario
FROM exame e
INNER JOIN consulta c ON e.id_consulta = c.id_consulta
INNER JOIN animal a ON c.id_animal = a.id_animal
INNER JOIN proprietario p ON a.id_proprietario = p.id_proprietario
INNER JOIN veterinario v ON c.id_veterinario = v.id_veterinario
WHERE e.resultado IS NULL OR e.data_resultado IS NULL
ORDER BY e.data_solicitacao ASC;

SELECT 
    v.nome AS veterinario,
    DATE_FORMAT(c.data_hora, '%Y-%m') AS mes,
    SUM(c.valor) AS faturado,
    SUM(CASE WHEN c.status_pagamento = 'PAGO' THEN c.valor ELSE 0 END) AS recebido
FROM veterinario v
INNER JOIN consulta c ON v.id_veterinario = c.id_veterinario
GROUP BY v.nome, DATE_FORMAT(c.data_hora, '%Y-%m')

UNION

SELECT 
    'TOTAL GERAL DA CLINICA' AS veterinario,
    DATE_FORMAT(c.data_hora, '%Y-%m') AS mes,
    SUM(c.valor) AS faturado,
    SUM(CASE WHEN c.status_pagamento = 'PAGO' THEN c.valor ELSE 0 END) AS recebido
FROM consulta c
GROUP BY DATE_FORMAT(c.data_hora, '%Y-%m');

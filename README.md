<div align="center">

# 🐾 Tratamento, Modelagem e Análise de Dados — Clínica Veterinária

**Estruturação, Higienização, Modelagem Relacional (MER/DER) e 10 Consultas Analíticas em MySQL para Gestão Clínica e Financeira**

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=postgresql&logoColor=white)
![MySQL Workbench](https://img.shields.io/badge/MySQL%20Workbench-00758F?style=for-the-badge&logo=mysql&logoColor=white)
![Draw.io](https://img.shields.io/badge/Draw.io-F08705?style=for-the-badge&logo=diagramsdotnet&logoColor=white)

</div>

---

## 🎯 Visão Resolutiva do Projeto

### 1. Problema
Clínicas veterinárias lidam diariamente com informações críticas e altamente conectadas: cadastro de tutores e animais (incluindo microchip), histórico de consultas, prescrições médicas, controle de vacinas e reforços, exames laboratoriais com laudos pendentes, internações em andamento e faturamento. Sem um banco de dados relacional estruturado, esses dados ficam dispersos, gerando risco de perda de histórico clínico, atrasos em vacinações, falhas na cobrança de consultas/diárias e dificuldade para acompanhar a produtividade da equipe.

### 2. Raciocínio
Para resolver o problema de ponta a ponta, o projeto seguiu o ciclo completo de engenharia de dados relacional:
- **Modelagem Conceitual (MER):** Mapeamento das entidades de negócio, atributos identificadores, chaves alternativas (`cpf`, `crmv`, `microchip`) e regras de cardinalidade/participação — incluindo relacionamento **N:N** entre veterinários e especializações e internação com ou sem consulta prévia (`ON DELETE SET NULL`).
- **Modelagem Física e Integridade (DER + DDL):** Tradução do MER para **12 tabelas normalizadas** em MySQL (`InnoDB`, `utf8mb4`), com integridade referencial (`ON DELETE RESTRICT / CASCADE / SET NULL`), `ENUM` para domínio controlado e restrições `CHECK` para impedir peso, temperatura ou valores negativos.
- **Visão Analítica (DML + DQL):** Carga de massa de dados fictícia, validação de operações **CRUD** e construção de **10 relatórios SQL estratégicos** para apoiar decisões clínicas, operacionais e financeiras.

### 3. Solução
Implementação completa do banco `clinica_veterinaria` no script [`scripts/clinica_veterinaria.sql`](scripts/clinica_veterinaria.sql), organizado em:
- **12 Tabelas Relacionais** cobrindo cadastro, atendimento clínico, prescrição detalhada, vacinação, exames e internação.
- **10 Consultas Gerenciais (DQL)** utilizando `INNER JOIN`, `GROUP BY`, `HAVING`, subconsultas (`NOT IN`), funções de data (`DATEDIFF`, `DATE_FORMAT`), condicionais (`CASE`) e `UNION`.

### 4. Resultado
Um banco de dados relacional íntegro, validado e testado no **MySQL Workbench** (com evidências de execução documentadas em [`docs/resultado_consultas_clinica_veterinaria.pdf`](docs/resultado_consultas_clinica_veterinaria.pdf)), capaz de centralizar o prontuário veterinário e transformar registros operacionais em indicadores claros para a gestão da clínica.

---

## 🗂️ Estrutura do Repositório

```text
projeto-banco-dados-clinica-veterinaria/
├── docs/
│   ├── mer_conceitual_vidapet.drawio                 # Diagrama editável (Draw.io)
│   └── resultado_consultas_clinica_veterinaria.pdf   # Evidências das 10 queries no MySQL Workbench
├── imagens/
│   ├── mer_conceitual_vidapet.jpg                    # Modelo Entidade-Relacionamento (MER)
│   └── der_fisico_workbench.png                      # Diagrama Entidade-Relacionamento Físico (DER)
├── scripts/
│   └── clinica_veterinaria.sql                       # Script completo (DDL, DML, CRUD e DQL)
├── .gitignore
└── README.md
```

---

## 🧩 Modelagem de Dados

### Modelo Conceitual (MER)
> Arquivo fonte editável disponível em [`docs/mer_conceitual_vidapet.drawio`](docs/mer_conceitual_vidapet.drawio).

![MER Conceitual - Clínica Veterinária VidaPet](imagens/mer_conceitual_vidapet.jpg)

### Modelo Físico (DER — MySQL Workbench)

![DER Físico - Clínica Veterinária VidaPet](imagens/der_fisico_workbench.png)

### Tabelas Implementadas (12)

| Domínio | Tabela | Descrição |
| :--- | :--- | :--- |
| **Cadastros Base** | `proprietario` | Dados cadastrais e endereço completo dos tutores (`cpf` único) |
| **Cadastros Base** | `animal` | Dados dos pets, espécie, raça, sexo (`ENUM`), nascimento e `microchip` único |
| **Equipe Médica** | `veterinario` | Profissionais com `crmv` único e status `ativo` |
| **Equipe Médica** | `especializacao` | Especialidades veterinárias disponíveis na clínica |
| **Equipe Médica** | `veterinario_especializacao` | Tabela associativa (N:N) entre veterinários e especialidades |
| **Atendimento** | `consulta` | Prontuário clínico (`peso`, `temperatura`, `queixa_principal`, `diagnostico`, `valor`, `status_pagamento`) |
| **Atendimento** | `prescricao` | Cabeçalho da receita vinculada à consulta (`1:1`) |
| **Atendimento** | `item_prescricao` | Medicamentos, dosagem, frequência, duração e via de administração |
| **Prevenção** | `vacina` | Catálogo de vacinas, fabricantes e doenças prevenidas |
| **Prevenção** | `vacinacao` | Registro de aplicações, lote, dose e data de reforço |
| **Diagnóstico** | `exame` | Exames solicitados por consulta, laboratório e status de resultado/laudo |
| **Internação** | `internacao` | Controle de entradas/saídas, motivo, valor da diária e vínculo opcional com consulta |

---

## 📊 Consultas Analíticas Implementadas (10)

Todas as consultas estão no final do script [`scripts/clinica_veterinaria.sql`](scripts/clinica_veterinaria.sql) e possuem captura de resultados no PDF [`docs/resultado_consultas_clinica_veterinaria.pdf`](docs/resultado_consultas_clinica_veterinaria.pdf):

1. **Animais por proprietário:** Listagem de todos os pets e dados de microchip filtrados por CPF do tutor.
2. **Histórico clínico cronológico:** Evolução de peso, temperatura, queixas, diagnósticos e valores de um animal.
3. **Vacinação em atraso:** Identificação de reforços vencidos com cálculo automático de dias em atraso (`DATEDIFF`).
4. **Produtividade por veterinário:** Total de consultas e faturamento agrupados por profissional em um período.
5. **Inadimplência por tutor:** Consultas com `status_pagamento = 'PENDENTE'` agrupadas por proprietário e saldo em aberto.
6. **Internações ativas:** Pets atualmente internados (`data_saida IS NULL`) com dias de internação e custo acumulado até a data.
7. **Ranking de medicamentos:** Medicamentos mais prescritos em ordem decrescente de frequência.
8. **Animais sem vacinação:** Identificação via subconsulta (`NOT IN`) de pets que nunca receberam vacina na clínica.
9. **Exames com laudo pendente:** Solicitações laboratoriais ainda sem data ou texto de resultado.
10. **Faturamento mensal por profissional + Total Geral:** Consolidação mensal (`DATE_FORMAT`) separando valor faturado e valor efetivamente recebido (`CASE`) com totalizador via `UNION`.

---

## ▶️ Como Executar Localmente

1. Abra o **MySQL Workbench** (ou outro cliente MySQL compatível).
2. Abra o arquivo [`scripts/clinica_veterinaria.sql`](scripts/clinica_veterinaria.sql).
3. Execute o script completo — ele recria o schema `clinica_veterinaria`, cria as 12 tabelas, popula os dados fictícios, valida os testes de CRUD e executa as 10 consultas analíticas.

---

<div align="center">
  <sub>Desenvolvido por <a href="https://github.com/AdriellyMenezes">Adrielly Menezes Viana</a> — Graduanda em Gestão da Tecnologia da Informação (Fatec Jundiaí)</sub>
</div>

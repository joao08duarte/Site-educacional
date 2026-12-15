# Site-educacional
Plataforma web educacional gratuita para consulta de conteúdos do Ensino Fundamental e do Ensino Médio.  

# Plataforma Educacional

## 1. Sobre o projeto

A Plataforma Educacional é um sistema web que tem como objetivo disponibilizar conteúdos escolares gratuitos do Ensino Fundamental e do Ensino Médio.

O sistema permitirá que os usuários acessem os níveis de ensino e consultem conteúdos educacionais organizados por matéria, facilitando a busca por informações e materiais de estudo.

A plataforma também contará com administradores responsáveis pelo gerenciamento dos conteúdos disponibilizados.

## 2. Objetivo

Desenvolver um sistema web educacional que facilite o acesso a conteúdos escolares gratuitos, organizados de acordo com o nível de ensino e a matéria correspondente.

## 3. Funcionalidades principais

- Cadastro e identificação de usuários.
- Acesso dos alunos aos níveis de ensino.
- Consulta de conteúdos educacionais.
- Organização dos conteúdos por nível de ensino e matéria.
- Gerenciamento dos conteúdos pelos administradores.

## 4. Requisitos 

- **R01:** O sistema deve armazenar os dados dos usuários.
- **R02:** O sistema deve distinguir alunos e administradores.
- **R03:** O sistema deve permitir que os alunos acessem os níveis de ensino.
- **R04:** O sistema deve disponibilizar conteúdos educacionais associados aos níveis de ensino.
- **R05:** O sistema deve permitir a consulta dos conteúdos por matéria.
- **R06:** O sistema deve permitir que os administradores gerenciem os conteúdos.

## 5. Regras

- **R01:** A plataforma será destinada à disponibilização de conteúdos do Ensino Fundamental e do Ensino Médio.
- **R02:** Os usuários serão classificados como alunos ou administradores.
- **R03:** Os alunos estarão relacionados aos níveis de ensino por meio do relacionamento Pertence.
- **R04:** Os níveis de ensino estarão relacionados aos conteúdos por meio do relacionamento Possui.
- **R05:** Cada conteúdo estará associado a um nível de ensino.
- **R06:** Os administradores serão responsáveis pelo gerenciamento dos conteúdos.
- **R07:** Os conteúdos terão título, descrição e matéria.

## 6. Modelo Entidade-Relacionamento (MER)

O modelo conceitual do banco de dados é composto pelas seguintes entidades:

### Usuário
Armazena as informações gerais dos usuários, incluindo identificador, nome, e-mail e senha.

### Aluno
Representa o usuário que acessa os níveis de ensino e consulta os conteúdos educacionais. Possui o atributo matrícula.

### Administrador
Representa o usuário responsável pelo gerenciamento dos conteúdos da plataforma. Possui o atributo código_administrador

### Nível de Ensino
Representa os níveis escolares disponibilizados pelo sistema, como Ensino Fundamental e Ensino Médio.

### Conteúdo
Armazena os materiais educacionais disponibilizados na plataforma, incluindo identificador, título, descrição e matéria.

### Relacionamentos

- **Pertence:** relaciona os alunos aos níveis de ensino.
- **Possui:** relaciona os níveis de ensino aos conteúdos.
- **Admin_conteúdo (Gerencia):** representa o gerenciamento dos conteúdos pelos administradores.

A entidade Usuário é especializada em Aluno e Administrador, permitindo que os dois tipos compartilhem os atributos gerais de usuário.

### Imagem do modelo conceitual

![Modelo Entidade-Relacionamento do Banco Escolar](mer-banco-escolar.png)


## 7. Modelo Lógico Relacional

O modelo lógico apresenta a estrutura das tabelas do banco de dados, seus atributos, chaves primárias e estrangeiras e os relacionamentos entre elas.

![Modelo Lógico Relacional](Modelo%20lógico%20relacional.png)


# Modelo Lógico/Relacional Normalizado (APD2)

## 📋 Tabelas Mapeadas

O modelo é composto por **6 tabelas**:

| Tabela | Campos | PK | FK |
|---|---|---|---|
| **Usuário** | ID_usuario, Nome, Email, Senha | ID_usuario | — |
| **Aluno** | Matrícula, fk_Usuário_ID_usuario, fk_Nível_ensino_Nível | Matrícula | fk_Usuário_ID_usuario, fk_Nível_ensino_Nível |
| **Administrador** | Código_adm, fk_Usuário_ID_usuario | Código_adm | fk_Usuário_ID_usuario |
| **Gerenciamento** | Data_acessos, Modificação, fk_Administrador_fk_Usuário_ID_usuario, fk_Conteúdo_ID_conteudo | Data_acessos, fk_Administrador_fk_Usuário_ID_usuario, fk_Conteúdo_ID_conteudo | fk_Administrador_fk_Usuário_ID_usuario, fk_Conteúdo_ID_conteudo |
| **Nível_Ensino** | ID_Nível | ID_Nível | — |
| **Conteúdo** | ID_conteudo, Título, Descrição, materia, fk_Nível_ensino_Nível | ID_conteudo | fk_Nível_ensino_Nível |

### Relacionamentos

- **Aluno** e **Administrador** são especializações de **Usuário**.
- Os **Conteúdos** são organizados por **Nível de Ensino**.
- **Admin_Conteúdo_Gerência** é uma tabela associativa que registra quais administradores gerenciam quais conteúdos.

## 🔍 Análise de Normalização

Foram analisadas as dependências funcionais de cada tabela:

| Tabela | Dependência Funcional |
|---|---|
| Usuário | `{ID_usuario} → {Nome, Email, Senha}` |
| Administrador | `{Código_adm} → {fk_Usuário_ID_usuario}` |
| Gerenciamento | `{data_acesso,fk_Administrador, fk_Conteúdo} → {modificacao}` |
| Conteúdo | `{ID_conteudo} → {Título, Descrição, materia, fk_Nível_ensino_Nível}` |
| Aluno | `{Matrícula} → {fk_Usuário_ID_usuario, fk_Nível_ensino_Nível}` |
| Nível_Ensino | `{ID_Nível} → {}` |

### Formas Normais Aplicadas

- **1ª Forma Normal (1FN):** todos os atributos são atômicos.
- **2ª Forma Normal (2FN):** Todo atributo não-chave depende totalmente da chave primária. Na tabela Gerenciamento, a chave primária é composta por data_acesso, fk_administrador e fk_id_conteudo. O atributo modificacao depende da combinação dos três atributos, não de apenas uma parte da chave. Portanto, não há dependências parciais, atendendo ao requisito da Segunda Forma Normal (2FN).
- **3ª Forma Normal (3FN):** nenhum atributo não-chave depende transitivamente da chave primária.

### Conclusão

As tabelas **Usuário, Administrador, Conteúdo, Aluno e Admin_Conteúdo_Gerência** atendem à **1FN, 2FN e 3FN**.
A tabela **Nível_Ensino** possui um único atributo atômico, portanto não viola nenhuma regra de normalização.

# Modelo Físico (APD3)

Script de criação das tabelas: [`Criar_tabelas.sql`](./Criar_tabelas.sql)

## 8. Tabelas

| Tabela | Colunas | PK | FK |
|---|---|---|---|
| `usuarios` | id_usuario, nome, email, senha | id_usuario | — |
| `alunos` | matricula, fk_usuario_id_usuario, fk_nivel_ensino_nivel | matricula | fk_usuario_id_usuario → usuarios, fk_nivel_ensino_nivel → nivel_ensino |
| `administrador` | cod_adm, fk_usuario_id_usuario | cod_adm | fk_usuario_id_usuario → usuarios |
| `nivel_ensino` | ID_nivel | ID_nivel | — |
| `conteudos` | id_conteudo, titulo, descricao, materia, carga_horaria, fk_nivel_ensino_nivel | id_conteudo | fk_nivel_ensino_nivel → nivel_ensino |
| `gerenciamento` | data_acessos, modificacao, fk_administrador_fk_usuario_id_usuario, fk_conteudo_id_conteudo | data_acessos + fk_administrador_fk_usuario_id_usuario + fk_conteudo_id_conteudo | fk_administrador_fk_usuario_id_usuario → administrador, fk_conteudo_id_conteudo → conteudos |

## Decisões de implementação

- `alunos` e `administrador` são especializações de `usuarios`, ligadas por FK.
- A PK de `gerenciamento` inclui a data, então o mesmo administrador pode alterar o mesmo conteúdo em dias diferentes.
- Ao excluir um conteúdo, seus registros em `gerenciamento` são removidos (`ON DELETE CASCADE`).

## Scripts de manipulação de dados

- Inserção: [`Inserir_dados.sql`](./Inserir_dados.sql)
- Atualização: [`Atualizacao_de_dados.sql`](./Atualizacao_de_dados.sql)
- Apagamento: [`Apagamento_de_dados.sql`](./Apagamento_de_dados.sql)

## Consultas

Todos os scripts de consulta (`SELECT`) estão na raiz do repositório.

1. Consultas em uma única tabela: [`consulta.sql`](./consulta.sql)
   - Conteúdos cadastrados (título, matéria e descrição), ordenados por título: `SELECT`, `ORDER BY`
   - Usuários cadastrados (id, nome e e-mail), ordenados por nome: `SELECT`, `ORDER BY`

2. Consultas envolvendo múltiplas tabelas: [`consulta-multiplas.sql`](./consulta-multiplas.sql)
   - Níveis de ensino com carga horária total de conteúdos acima de 200, com total de conteúdos, soma e média da carga horária: `INNER JOIN`, `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`
   - Registros de gerenciamento de "Cadastro" entre 01/11/2026 e 10/11/2026, com administrador e conteúdo: `INNER JOIN` (4 tabelas), `BETWEEN`, `LIKE`, `ORDER BY`
   - Níveis de ensino com 3 ou mais conteúdos, ordenados pelo total: `INNER JOIN`, `COUNT`, `SUM`, `GROUP BY`, `HAVING`, `ORDER BY`

## Subconsulta

Arquivo: [`subconsulta.sql`](./subconsulta.sql)

Conteúdos nunca gerenciados por nenhum administrador: `NOT EXISTS`

## 9. Tecnologias

- Modelagem conceitual do banco de dados: brModelo 3.2.
- Sistema web e banco de dados: Supabase.

## 10. Status do projeto

Projeto acadêmico em desenvolvimento, com o modelo conceitual, modelo lógico e modelo fisíco do banco de dados elaborado.

## 11. Autores

- João Gabriel
- Caio L.

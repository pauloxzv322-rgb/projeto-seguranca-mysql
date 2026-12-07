# Segurança e Controle de Acesso em MySQL (`loja_vestuario_seg`)

Projeto prático de administração de banco de dados focado na implementação do **Princípio do Menor Privilégio (PoLP)**, controle granular de permissões (`GRANT`/`REVOKE`), proteção de dados pessoais (LGPD) e integridade referencial em um sistema de loja de vestuário.

---

## Estrutura do Banco de Dados

O banco **`loja_vestuario_seg`** é composto por três tabelas principais inter-relacionadas:

* **`produto`**: Catálogo de peças de vestuário (ID, nome, tamanho, cor, preço e estoque).
* **`cliente`**: Cadastro de clientes com proteção contra duplicidade de dados sensíveis (`email` definido como `UNIQUE`).
* **`pedido`**: Registro de vendas relacionando `cliente_id` e `produto_id` por meio de chaves estrangeiras (`FOREIGN KEY`).

---

## Matriz de Usuários e Permissões

Os acessos foram segmentados conforme a responsabilidade de cada integrante e conta técnica:

| Perfil / Função | Integrante | Usuário MySQL | Permissões Concedidas |
| :--- | :--- | :--- | :--- |
| **Administrador** | Paulo Henrique | `administrador` | Controle total (`ALL PRIVILEGES` + `GRANT OPTION`) em todo o banco. |
| **Suporte** | Davi Coroinha | `suporte` | Consulta (`SELECT`) em `cliente` e `pedido`; alteração (`UPDATE`) restrita apenas à coluna `status` de `pedido`. |
| **Financeiro** | Luan Laffaet | `financeiro1` | Somente leitura (`SELECT`) nas tabelas `produto`, `cliente` e `pedido`. |
| **Sistema / Web** | Conta Técnica | `site_loja` | Consulta (`SELECT`) em `produto` e inserção (`INSERT`) de novos registros em `pedido`. |

---

## Validação e Testes de Segurança

Para comprovar a eficácia das regras aplicadas, foram realizados testes práticos divididos em duas frentes:

1. **Auditoria e Controle Total (Administrador):**
   * Verificação de privilégios ativos com `SHOW GRANTS`.
   * Execução completa do ciclo CRUD (`SELECT`, `INSERT`, `UPDATE` e `DELETE`) sem restrições de acesso.
2. **Bloqueios de Permissão e Integridade:**
   * **Erro `1142` (Command Denied):** Tentativas de alteração ou exclusão indevida realizadas por usuários restritos (Suporte, Financeiro e Sistema) foram bloqueadas pelo servidor.
   * **Erro `1062` (Duplicate Entry):** Bloqueio automático ao tentar cadastrar dois clientes com o mesmo endereço de e-mail.
   * **Erro `1452` (Foreign Key Constraint):** Bloqueio ao tentar registrar um pedido vinculado a um cliente ou produto inexistente.

---

## Arquivo Principal

* [`projeto-seguranca-mysql.sql`](./projeto-seguranca-mysql.sql): Script contendo a criação do banco, estrutura das tabelas, carga inicial de dados, criação dos usuários, atribuição de privilégios e roteiro de testes.

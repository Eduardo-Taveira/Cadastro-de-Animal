-- =====================================================================
-- Banco GESTAO_ANIMAL (cadastro de animais / Admin) - criação do zero.
-- Rode este arquivo inteiro no SQL Server (SSMS, Azure Data Studio ou sqlcmd).
-- =====================================================================
IF DB_ID('GESTAO_ANIMAL') IS NULL CREATE DATABASE GESTAO_ANIMAL;
GO
USE GESTAO_ANIMAL;
GO

CREATE TABLE [dbo].[ADESTRAMENTO] (
    [id_adestramento] int IDENTITY(1,1) NOT NULL,
    [id_animal] int NOT NULL,
    [id_profissional] int NULL,
    [data_adestramento] date NULL,
    [comportamento_alvo] varchar(100) NULL,
    [metodo] varchar(150) NULL,
    [nivel] varchar(30) NULL,
    [resultado_final] varchar(30) NULL,
    [tempo] varchar(50) NULL,
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK__ADESTRAM__BD3472059F565B6A] PRIMARY KEY ([id_adestramento])
);
GO

CREATE TABLE [dbo].[ADESTRAMENTO_TRUQUE] (
    [id_truque] int IDENTITY(1,1) NOT NULL,
    [id_adestramento] int NOT NULL,
    [truque] varchar(60) NOT NULL,
    CONSTRAINT [PK__ADESTRAM__1354EE751BCBED09] PRIMARY KEY ([id_truque])
);
GO

CREATE TABLE [dbo].[ADOTACAO] (
    [id_adocao] int IDENTITY(1,1) NOT NULL,
    [id_solicitacao] int NOT NULL,
    [id_animal] int NOT NULL,
    [id_adotante] int NOT NULL,
    [data_adocao] date NOT NULL,
    [termo_assinado] bit NOT NULL DEFAULT ((0)),
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK_ADOTACAO] PRIMARY KEY ([id_adocao])
);
GO

CREATE TABLE [dbo].[ANIMAL] (
    [id_animal] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(100) NOT NULL,
    [especie] varchar(50) NOT NULL,
    [raca] varchar(60) NULL,
    [sexo] char(1) NULL,
    [porte] varchar(10) NULL,
    [idade] varchar(100) NULL,
    [peso] decimal(5,2) NULL,
    [cor] varchar(50) NULL,
    [microchip] varchar(30) NULL,
    [castrado] bit NOT NULL DEFAULT ((0)),
    [vacinado] bit NOT NULL DEFAULT ((0)),
    [data_entrada] date NULL,
    [origem] varchar(80) NULL,
    [status] varchar(20) NOT NULL,
    [observacao] varchar(255) NULL,
    [rg] varchar(100) NULL,
    [descricao] varchar(1000) NULL,
    [personalidade] varchar(30) NULL,
    [ambiente] varchar(20) NULL,
    [exercicio] varchar(20) NULL,
    [experiencia] varchar(20) NULL,
    [alergico] bit NOT NULL DEFAULT ((0)),
    [vermifugado] bit NOT NULL DEFAULT ((0)),
    [microchipado] bit NOT NULL DEFAULT ((0)),
    [idade_detalhada] varchar(50) NULL,
    [peso_detalhado] varchar(50) NULL,
    [faixa_idade] varchar(40) NULL,
    [faixa_peso] varchar(30) NULL,
    [criado_em] datetime NOT NULL DEFAULT (getdate()),
    [atualizado_em] datetime NULL,
    CONSTRAINT [PK_ANIMAL] PRIMARY KEY ([id_animal]),
    CONSTRAINT [CK_ANIMAL_PORTE] CHECK ([porte] IS NULL OR ([porte]='grande' OR [porte]='medio' OR [porte]='pequeno' OR [porte]='G' OR [porte]='M' OR [porte]='P')),
    CONSTRAINT [CK_ANIMAL_STATUS] CHECK ([status]='falecido' OR [status]='adotado' OR [status]='festa_pijama' OR [status]='passeando' OR [status]='disponivel' OR [status]='indisponivel' OR [status]=N'Disponível' OR [status]=N'Adotado' OR [status]=N'Em Tratamento' OR [status]=N'Óbito'),
    CONSTRAINT [CK_ANIMAL_SEXO] CHECK ([sexo] IS NULL OR ([sexo]='F' OR [sexo]='M')),
    CONSTRAINT [CK_ANIMAL_PESO] CHECK ([peso] IS NULL OR [peso]>=(0))
);
GO

CREATE TABLE [dbo].[ANIMAL_USUARIO] (
    [id_animal] int NOT NULL,
    [id_usuario] int NOT NULL,
    [tipo_relacao] varchar(20) NOT NULL,
    [data_inicio] date NOT NULL,
    [data_fim] date NULL,
    CONSTRAINT [PK_ANIMAL_USUARIO] PRIMARY KEY ([id_animal], [id_usuario]),
    CONSTRAINT [CK_ANIMAL_USUARIO_DATAS] CHECK ([data_fim] IS NULL OR [data_fim]>=[data_inicio])
);
GO

CREATE TABLE [dbo].[BANNER] (
    [id_banner] int IDENTITY(1,1) NOT NULL,
    [titulo] nvarchar(120) NOT NULL,
    [subtitulo] nvarchar(200) NULL,
    [descricao] nvarchar(250) NULL,
    [texto_botao] nvarchar(40) NULL,
    [link_botao] varchar(300) NULL,
    [url_imagem] varchar(500) NULL,
    [ordem] int NOT NULL DEFAULT ((1)),
    [ativo] bit NOT NULL DEFAULT ((1)),
    [data_inicio] date NULL,
    [data_fim] date NULL,
    [criado_em] datetime NOT NULL DEFAULT (getdate()),
    [atualizado_em] datetime NULL,
    CONSTRAINT [PK__BANNER__752E7D9DEF042666] PRIMARY KEY ([id_banner]),
    CONSTRAINT [CK_BANNER_periodo] CHECK ([data_inicio] IS NULL OR [data_fim] IS NULL OR [data_fim]>=[data_inicio])
);
GO

CREATE TABLE [dbo].[DOENCA] (
    [id_doenca] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(80) NOT NULL,
    [descricao] varchar(255) NULL,
    CONSTRAINT [PK_DOENCA] PRIMARY KEY ([id_doenca]),
    CONSTRAINT [UQ_DOENCA_NOME] UNIQUE ([nome])
);
GO

CREATE TABLE [dbo].[ENDERECO] (
    [id_endereco] int IDENTITY(1,1) NOT NULL,
    [id_usuario] int NOT NULL,
    [cep] varchar(10) NULL,
    [logradouro] varchar(120) NULL,
    [numero] varchar(10) NULL,
    [complemento] varchar(60) NULL,
    [bairro] varchar(60) NULL,
    [cidade] varchar(60) NULL,
    [uf] char(2) NULL,
    CONSTRAINT [PK_ENDERECO] PRIMARY KEY ([id_endereco])
);
GO

CREATE TABLE [dbo].[ENTRADA_ESTOQUE] (
    [id_entrada] int IDENTITY(1,1) NOT NULL,
    [id_fornecedor] int NOT NULL,
    [data_entrada] date NOT NULL,
    [nota_fiscal] varchar(50) NULL,
    [valor_total] decimal(10,2) NOT NULL,
    CONSTRAINT [PK_ENTRADA_ESTOQUE] PRIMARY KEY ([id_entrada]),
    CONSTRAINT [CK_ENTRADA_ESTOQUE_VALOR] CHECK ([valor_total]>=(0))
);
GO

CREATE TABLE [dbo].[ENTRADA_ESTOQUE_ITEM] (
    [id_entrada] int NOT NULL,
    [id_produto] int NOT NULL,
    [quantidade] decimal(10,2) NOT NULL,
    [valor_unitario] decimal(10,2) NOT NULL,
    CONSTRAINT [PK_ENTRADA_ESTOQUE_ITEM] PRIMARY KEY ([id_entrada], [id_produto]),
    CONSTRAINT [CK_ENTRADA_ITEM_QTD] CHECK ([quantidade]>(0)),
    CONSTRAINT [CK_ENTRADA_ITEM_VALOR] CHECK ([valor_unitario]>=(0))
);
GO

CREATE TABLE [dbo].[FABRICANTE] (
    [id_fabricante] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(100) NOT NULL,
    [pais] varchar(60) NULL,
    CONSTRAINT [PK_FABRICANTE] PRIMARY KEY ([id_fabricante])
);
GO

CREATE TABLE [dbo].[FORNECEDOR] (
    [id_fornecedor] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(100) NOT NULL,
    [cnpj] varchar(18) NULL,
    [telefone] varchar(20) NULL,
    [email] varchar(100) NULL,
    CONSTRAINT [PK_FORNECEDOR] PRIMARY KEY ([id_fornecedor])
);
GO

CREATE TABLE [dbo].[FOTO] (
    [id_foto] int IDENTITY(1,1) NOT NULL,
    [id_animal] int NOT NULL,
    [url_foto] varchar(255) NOT NULL,
    [principal] bit NOT NULL DEFAULT ((0)),
    [data_cadastro] datetime NOT NULL DEFAULT (getdate()),
    CONSTRAINT [PK_FOTO] PRIMARY KEY ([id_foto])
);
GO

CREATE TABLE [dbo].[FUNCAO] (
    [id_funcao] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(60) NOT NULL,
    [descricao] varchar(255) NULL,
    CONSTRAINT [PK_FUNCAO] PRIMARY KEY ([id_funcao]),
    CONSTRAINT [UQ_FUNCAO_NOME] UNIQUE ([nome])
);
GO

CREATE TABLE [dbo].[LOTE_PRODUTO] (
    [id_lote] int IDENTITY(1,1) NOT NULL,
    [id_produto] int NOT NULL,
    [numero_lote] varchar(30) NOT NULL,
    [data_validade] date NULL,
    [quantidade_atual] decimal(10,2) NOT NULL,
    CONSTRAINT [PK_LOTE_PRODUTO] PRIMARY KEY ([id_lote]),
    CONSTRAINT [UQ_LOTE_PRODUTO_NUMERO] UNIQUE ([id_produto], [numero_lote]),
    CONSTRAINT [CK_LOTE_PRODUTO_QTD] CHECK ([quantidade_atual]>=(0))
);
GO

CREATE TABLE [dbo].[LOTE_VACINA] (
    [id_lote_vacina] int IDENTITY(1,1) NOT NULL,
    [id_vacina] int NOT NULL,
    [id_fabricante] int NULL,
    [numero_lote] varchar(30) NOT NULL,
    [data_fabricacao] date NULL,
    [data_validade] date NOT NULL,
    [quantidade_total] int NOT NULL,
    [quantidade_disponivel] int NOT NULL,
    [id_entrada] int NULL,
    [valor_unitario] decimal(10,2) NULL,
    [responsavel] varchar(100) NULL,
    [temperatura] varchar(50) NULL,
    [local_armazenamento] varchar(100) NULL,
    CONSTRAINT [PK_LOTE_VACINA] PRIMARY KEY ([id_lote_vacina]),
    CONSTRAINT [UQ_LOTE_VACINA_NUMERO] UNIQUE ([numero_lote]),
    CONSTRAINT [CK_LOTE_VACINA_QTD] CHECK ([quantidade_total]>=(0) AND [quantidade_disponivel]>=(0) AND [quantidade_disponivel]<=[quantidade_total]),
    CONSTRAINT [CK_LOTE_VACINA_DATAS] CHECK ([data_fabricacao] IS NULL OR [data_validade]>=[data_fabricacao])
);
GO

CREATE TABLE [dbo].[MOVIMENTACAO] (
    [id_movimentacao] int IDENTITY(1,1) NOT NULL,
    [id_lote] int NOT NULL,
    [tipo] varchar(20) NOT NULL,
    [data_mov] datetime NOT NULL DEFAULT (getdate()),
    [quantidade] decimal(10,2) NOT NULL,
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK_MOVIMENTACAO] PRIMARY KEY ([id_movimentacao]),
    CONSTRAINT [CK_MOVIMENTACAO_TIPO] CHECK ([tipo]='Ajuste' OR [tipo]='Saída' OR [tipo]='Entrada'),
    CONSTRAINT [CK_MOVIMENTACAO_QTD] CHECK ([quantidade]>(0))
);
GO

CREATE TABLE [dbo].[NOTICIA] (
    [id_noticia] int IDENTITY(1,1) NOT NULL,
    [titulo] nvarchar(150) NOT NULL,
    [resumo] nvarchar(250) NULL,
    [conteudo] nvarchar(MAX) NULL,
    [url_imagem] varchar(500) NULL,
    [data_publicacao] date NOT NULL DEFAULT (CONVERT([date],getdate())),
    [ativo] bit NOT NULL DEFAULT ((1)),
    [criado_em] datetime NOT NULL DEFAULT (getdate()),
    [atualizado_em] datetime NULL,
    CONSTRAINT [PK__NOTICIA__1D4A6BA17E0EB93F] PRIMARY KEY ([id_noticia])
);
GO

CREATE TABLE [dbo].[PERMISSAO] (
    [id_permissao] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(60) NOT NULL,
    [descricao] varchar(255) NULL,
    CONSTRAINT [PK_PERMISSAO] PRIMARY KEY ([id_permissao]),
    CONSTRAINT [UQ_PERMISSAO_NOME] UNIQUE ([nome])
);
GO

CREATE TABLE [dbo].[PRODUTO] (
    [id_produto] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(100) NOT NULL,
    [categoria] varchar(50) NULL,
    [unidade] varchar(20) NULL,
    [descricao] varchar(255) NULL,
    CONSTRAINT [PK_PRODUTO] PRIMARY KEY ([id_produto])
);
GO

CREATE TABLE [dbo].[PROFISSIONAL] (
    [id_profissional] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(100) NOT NULL,
    [tipo] varchar(30) NOT NULL,
    [registro] varchar(30) NULL,
    [telefone] varchar(20) NULL,
    [email] varchar(100) NULL,
    CONSTRAINT [PK_PROFISSIONAL] PRIMARY KEY ([id_profissional])
);
GO

CREATE TABLE [dbo].[PRONTUARIO] (
    [id_prontuario] int IDENTITY(1,1) NOT NULL,
    [id_animal] int NOT NULL,
    [id_profissional] int NOT NULL,
    [data_atendimento] datetime NOT NULL,
    [descricao] varchar(MAX) NULL,
    [observacao] varchar(255) NULL,
    [status_tratamento] varchar(20) NULL,
    CONSTRAINT [PK_PRONTUARIO] PRIMARY KEY ([id_prontuario])
);
GO

CREATE TABLE [dbo].[PRONTUARIO_DOENCA] (
    [id_prontuario] int NOT NULL,
    [id_doenca] int NOT NULL,
    [data_diagnostico] date NOT NULL,
    [tratamento] varchar(255) NULL,
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK_PRONTUARIO_DOENCA] PRIMARY KEY ([id_prontuario], [id_doenca])
);
GO

CREATE TABLE [dbo].[PRONTUARIO_VACINA] (
    [id_prontuario] int NOT NULL,
    [id_vacina_aplicada] int NOT NULL,
    [data_aplicacao] date NOT NULL,
    [proxima_data] date NULL,
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK_PRONTUARIO_VACINA] PRIMARY KEY ([id_prontuario], [id_vacina_aplicada]),
    CONSTRAINT [CK_PRONTUARIO_VACINA_DATAS] CHECK ([proxima_data] IS NULL OR [proxima_data]>=[data_aplicacao])
);
GO

CREATE TABLE [dbo].[SOLICITACAO_ADOCAO] (
    [id_solicitacao] int IDENTITY(1,1) NOT NULL,
    [id_usuario] int NOT NULL,
    [data_solicitacao] datetime NOT NULL DEFAULT (getdate()),
    [status] varchar(20) NOT NULL,
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK_SOLICITACAO_ADOCAO] PRIMARY KEY ([id_solicitacao]),
    CONSTRAINT [CK_SOLICITACAO_ADOCAO_STATUS] CHECK ([status]='Cancelada' OR [status]='Rejeitada' OR [status]='Aprovada' OR [status]='Aguardando')
);
GO

CREATE TABLE [dbo].[SOLICITACAO_ANIMAL] (
    [id_solicitacao] int NOT NULL,
    [id_animal] int NOT NULL,
    CONSTRAINT [PK_SOLICITACAO_ANIMAL] PRIMARY KEY ([id_solicitacao], [id_animal])
);
GO

CREATE TABLE [dbo].[USUARIO] (
    [id_usuario] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(100) NOT NULL,
    [email] varchar(100) NOT NULL,
    [telefone] varchar(20) NULL,
    [senha] varchar(255) NOT NULL,
    [cpf_cnpj] varchar(18) NULL,
    [tipo_pessoa] char(1) NOT NULL,
    [data_nasc] date NULL,
    [data_cadastro] datetime NOT NULL DEFAULT (getdate()),
    [status] char(1) NOT NULL DEFAULT ('A'),
    CONSTRAINT [PK_USUARIO] PRIMARY KEY ([id_usuario]),
    CONSTRAINT [UQ_USUARIO_CPF_CNPJ] UNIQUE ([cpf_cnpj]),
    CONSTRAINT [UQ_USUARIO_EMAIL] UNIQUE ([email]),
    CONSTRAINT [CK_USUARIO_TIPO_PESSOA] CHECK ([tipo_pessoa]='J' OR [tipo_pessoa]='F'),
    CONSTRAINT [CK_USUARIO_STATUS] CHECK ([status]='I' OR [status]='A')
);
GO

CREATE TABLE [dbo].[USUARIO_FUNCAO] (
    [id_usuario] int NOT NULL,
    [id_funcao] int NOT NULL,
    [data_inicio] date NOT NULL,
    [data_fim] date NULL,
    CONSTRAINT [PK_USUARIO_FUNCAO] PRIMARY KEY ([id_usuario], [id_funcao]),
    CONSTRAINT [CK_USUARIO_FUNCAO_DATAS] CHECK ([data_fim] IS NULL OR [data_fim]>=[data_inicio])
);
GO

CREATE TABLE [dbo].[USUARIO_PERMISSAO] (
    [id_usuario] int NOT NULL,
    [id_permissao] int NOT NULL,
    CONSTRAINT [PK_USUARIO_PERMISSAO] PRIMARY KEY ([id_usuario], [id_permissao])
);
GO

CREATE TABLE [dbo].[VACINA] (
    [id_vacina] int IDENTITY(1,1) NOT NULL,
    [nome] varchar(100) NOT NULL,
    [descricao] varchar(255) NULL,
    [especie] varchar(100) NULL,
    [tipo] varchar(100) NULL,
    CONSTRAINT [PK_VACINA] PRIMARY KEY ([id_vacina]),
    CONSTRAINT [UQ_VACINA_NOME] UNIQUE ([nome])
);
GO

CREATE TABLE [dbo].[VACINA_ANIMAL] (
    [id_vacina_animal] int IDENTITY(1,1) NOT NULL,
    [id_animal] int NOT NULL,
    [nome_vacina] varchar(100) NOT NULL,
    [lote] varchar(50) NULL,
    [data_aplicacao] date NULL,
    [data_validade] date NULL,
    [dose_recomendada] varchar(30) NULL,
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK__VACINA_A__DC00B3928677FB86] PRIMARY KEY ([id_vacina_animal])
);
GO

CREATE TABLE [dbo].[VACINA_APLICADA] (
    [id_vacina_aplicada] int IDENTITY(1,1) NOT NULL,
    [id_lote_vacina] int NOT NULL,
    [id_profissional] int NOT NULL,
    [observacao] varchar(255) NULL,
    CONSTRAINT [PK_VACINA_APLICADA] PRIMARY KEY ([id_vacina_aplicada])
);
GO

-- Relacionamentos (chaves estrangeiras)
ALTER TABLE [dbo].[ADESTRAMENTO] ADD CONSTRAINT [FK_ADESTRAMENTO_ANIMAL] FOREIGN KEY ([id_animal]) REFERENCES [dbo].[ANIMAL] ([id_animal]) ON DELETE CASCADE;
GO
ALTER TABLE [dbo].[ADESTRAMENTO] ADD CONSTRAINT [FK_ADESTRAMENTO_PROFISSIONAL] FOREIGN KEY ([id_profissional]) REFERENCES [dbo].[PROFISSIONAL] ([id_profissional]) ;
GO
ALTER TABLE [dbo].[ADOTACAO] ADD CONSTRAINT [FK_ADOCAO_ADOTANTE] FOREIGN KEY ([id_adotante]) REFERENCES [dbo].[USUARIO] ([id_usuario]) ;
GO
ALTER TABLE [dbo].[ADOTACAO] ADD CONSTRAINT [FK_ADOCAO_ANIMAL] FOREIGN KEY ([id_animal]) REFERENCES [dbo].[ANIMAL] ([id_animal]) ;
GO
ALTER TABLE [dbo].[ADOTACAO] ADD CONSTRAINT [FK_ADOCAO_SOLICITACAO] FOREIGN KEY ([id_solicitacao]) REFERENCES [dbo].[SOLICITACAO_ADOCAO] ([id_solicitacao]) ;
GO
ALTER TABLE [dbo].[ANIMAL_USUARIO] ADD CONSTRAINT [FK_ANIMAL_USUARIO_ANIMAL] FOREIGN KEY ([id_animal]) REFERENCES [dbo].[ANIMAL] ([id_animal]) ;
GO
ALTER TABLE [dbo].[ANIMAL_USUARIO] ADD CONSTRAINT [FK_ANIMAL_USUARIO_USUARIO] FOREIGN KEY ([id_usuario]) REFERENCES [dbo].[USUARIO] ([id_usuario]) ;
GO
ALTER TABLE [dbo].[ENDERECO] ADD CONSTRAINT [FK_ENDERECO_USUARIO] FOREIGN KEY ([id_usuario]) REFERENCES [dbo].[USUARIO] ([id_usuario]) ;
GO
ALTER TABLE [dbo].[ENTRADA_ESTOQUE] ADD CONSTRAINT [FK_ENTRADA_ESTOQUE_FORNECEDOR] FOREIGN KEY ([id_fornecedor]) REFERENCES [dbo].[FORNECEDOR] ([id_fornecedor]) ;
GO
ALTER TABLE [dbo].[ENTRADA_ESTOQUE_ITEM] ADD CONSTRAINT [FK_ENTRADA_ESTOQUE_ITEM_ENTRADA] FOREIGN KEY ([id_entrada]) REFERENCES [dbo].[ENTRADA_ESTOQUE] ([id_entrada]) ;
GO
ALTER TABLE [dbo].[ENTRADA_ESTOQUE_ITEM] ADD CONSTRAINT [FK_ENTRADA_ESTOQUE_ITEM_PRODUTO] FOREIGN KEY ([id_produto]) REFERENCES [dbo].[PRODUTO] ([id_produto]) ;
GO
ALTER TABLE [dbo].[FOTO] ADD CONSTRAINT [FK_FOTO_ANIMAL] FOREIGN KEY ([id_animal]) REFERENCES [dbo].[ANIMAL] ([id_animal]) ;
GO
ALTER TABLE [dbo].[LOTE_PRODUTO] ADD CONSTRAINT [FK_LOTE_PRODUTO_PRODUTO] FOREIGN KEY ([id_produto]) REFERENCES [dbo].[PRODUTO] ([id_produto]) ;
GO
ALTER TABLE [dbo].[LOTE_VACINA] ADD CONSTRAINT [FK_LOTE_VACINA_ENTRADA] FOREIGN KEY ([id_entrada]) REFERENCES [dbo].[ENTRADA_ESTOQUE] ([id_entrada]) ;
GO
ALTER TABLE [dbo].[LOTE_VACINA] ADD CONSTRAINT [FK_LOTE_VACINA_FABRICANTE] FOREIGN KEY ([id_fabricante]) REFERENCES [dbo].[FABRICANTE] ([id_fabricante]) ;
GO
ALTER TABLE [dbo].[LOTE_VACINA] ADD CONSTRAINT [FK_LOTE_VACINA_VACINA] FOREIGN KEY ([id_vacina]) REFERENCES [dbo].[VACINA] ([id_vacina]) ;
GO
ALTER TABLE [dbo].[MOVIMENTACAO] ADD CONSTRAINT [FK_MOVIMENTACAO_LOTE] FOREIGN KEY ([id_lote]) REFERENCES [dbo].[LOTE_PRODUTO] ([id_lote]) ;
GO
ALTER TABLE [dbo].[PRONTUARIO] ADD CONSTRAINT [FK_PRONTUARIO_ANIMAL] FOREIGN KEY ([id_animal]) REFERENCES [dbo].[ANIMAL] ([id_animal]) ;
GO
ALTER TABLE [dbo].[PRONTUARIO_DOENCA] ADD CONSTRAINT [FK_PRONTUARIO_DOENCA_DOENCA] FOREIGN KEY ([id_doenca]) REFERENCES [dbo].[DOENCA] ([id_doenca]) ;
GO
ALTER TABLE [dbo].[PRONTUARIO_DOENCA] ADD CONSTRAINT [FK_PRONTUARIO_DOENCA_PRONTUARIO] FOREIGN KEY ([id_prontuario]) REFERENCES [dbo].[PRONTUARIO] ([id_prontuario]) ;
GO
ALTER TABLE [dbo].[PRONTUARIO] ADD CONSTRAINT [FK_PRONTUARIO_PROFISSIONAL] FOREIGN KEY ([id_profissional]) REFERENCES [dbo].[PROFISSIONAL] ([id_profissional]) ;
GO
ALTER TABLE [dbo].[PRONTUARIO_VACINA] ADD CONSTRAINT [FK_PRONTUARIO_VACINA_APLICADA] FOREIGN KEY ([id_vacina_aplicada]) REFERENCES [dbo].[VACINA_APLICADA] ([id_vacina_aplicada]) ;
GO
ALTER TABLE [dbo].[PRONTUARIO_VACINA] ADD CONSTRAINT [FK_PRONTUARIO_VACINA_PRONTUARIO] FOREIGN KEY ([id_prontuario]) REFERENCES [dbo].[PRONTUARIO] ([id_prontuario]) ;
GO
ALTER TABLE [dbo].[SOLICITACAO_ADOCAO] ADD CONSTRAINT [FK_SOLICITACAO_ADOCAO_USUARIO] FOREIGN KEY ([id_usuario]) REFERENCES [dbo].[USUARIO] ([id_usuario]) ;
GO
ALTER TABLE [dbo].[SOLICITACAO_ANIMAL] ADD CONSTRAINT [FK_SOLICITACAO_ANIMAL_ANIMAL] FOREIGN KEY ([id_animal]) REFERENCES [dbo].[ANIMAL] ([id_animal]) ;
GO
ALTER TABLE [dbo].[SOLICITACAO_ANIMAL] ADD CONSTRAINT [FK_SOLICITACAO_ANIMAL_SOLICITACAO] FOREIGN KEY ([id_solicitacao]) REFERENCES [dbo].[SOLICITACAO_ADOCAO] ([id_solicitacao]) ;
GO
ALTER TABLE [dbo].[ADESTRAMENTO_TRUQUE] ADD CONSTRAINT [FK_TRUQUE_ADESTRAMENTO] FOREIGN KEY ([id_adestramento]) REFERENCES [dbo].[ADESTRAMENTO] ([id_adestramento]) ON DELETE CASCADE;
GO
ALTER TABLE [dbo].[USUARIO_FUNCAO] ADD CONSTRAINT [FK_USUARIO_FUNCAO_FUNCAO] FOREIGN KEY ([id_funcao]) REFERENCES [dbo].[FUNCAO] ([id_funcao]) ;
GO
ALTER TABLE [dbo].[USUARIO_FUNCAO] ADD CONSTRAINT [FK_USUARIO_FUNCAO_USUARIO] FOREIGN KEY ([id_usuario]) REFERENCES [dbo].[USUARIO] ([id_usuario]) ;
GO
ALTER TABLE [dbo].[USUARIO_PERMISSAO] ADD CONSTRAINT [FK_USUARIO_PERMISSAO_PERMISSAO] FOREIGN KEY ([id_permissao]) REFERENCES [dbo].[PERMISSAO] ([id_permissao]) ;
GO
ALTER TABLE [dbo].[USUARIO_PERMISSAO] ADD CONSTRAINT [FK_USUARIO_PERMISSAO_USUARIO] FOREIGN KEY ([id_usuario]) REFERENCES [dbo].[USUARIO] ([id_usuario]) ;
GO
ALTER TABLE [dbo].[VACINA_ANIMAL] ADD CONSTRAINT [FK_VACINA_ANIMAL_ANIMAL] FOREIGN KEY ([id_animal]) REFERENCES [dbo].[ANIMAL] ([id_animal]) ON DELETE CASCADE;
GO
ALTER TABLE [dbo].[VACINA_APLICADA] ADD CONSTRAINT [FK_VACINA_APLICADA_LOTE] FOREIGN KEY ([id_lote_vacina]) REFERENCES [dbo].[LOTE_VACINA] ([id_lote_vacina]) ;
GO
ALTER TABLE [dbo].[VACINA_APLICADA] ADD CONSTRAINT [FK_VACINA_APLICADA_PROFISSIONAL] FOREIGN KEY ([id_profissional]) REFERENCES [dbo].[PROFISSIONAL] ([id_profissional]) ;
GO

-- Índices
CREATE INDEX [IX_FOTO_ID_ANIMAL] ON [dbo].[FOTO] ([id_animal]);
GO
CREATE INDEX [IX_SOLICITACAO_ADOCAO_ID_USUARIO] ON [dbo].[SOLICITACAO_ADOCAO] ([id_usuario]);
GO
CREATE INDEX [IX_SOLICITACAO_ANIMAL_ID_ANIMAL] ON [dbo].[SOLICITACAO_ANIMAL] ([id_animal]);
GO
CREATE INDEX [IX_ADOCAO_ID_ANIMAL] ON [dbo].[ADOTACAO] ([id_animal]);
GO
CREATE INDEX [IX_ADOCAO_ID_ADOTANTE] ON [dbo].[ADOTACAO] ([id_adotante]);
GO
CREATE INDEX [IX_PRONTUARIO_ID_ANIMAL] ON [dbo].[PRONTUARIO] ([id_animal]);
GO
CREATE INDEX [IX_PRONTUARIO_ID_PROFISSIONAL] ON [dbo].[PRONTUARIO] ([id_profissional]);
GO
CREATE INDEX [IX_PRONTUARIO_DOENCA_ID_DOENCA] ON [dbo].[PRONTUARIO_DOENCA] ([id_doenca]);
GO
CREATE INDEX [IX_LOTE_VACINA_ID_VACINA] ON [dbo].[LOTE_VACINA] ([id_vacina]);
GO
CREATE INDEX [IX_LOTE_VACINA_ID_FABRICANTE] ON [dbo].[LOTE_VACINA] ([id_fabricante]);
GO
CREATE INDEX [IX_VACINA_APLICADA_ID_LOTE] ON [dbo].[VACINA_APLICADA] ([id_lote_vacina]);
GO
CREATE INDEX [IX_VACINA_APLICADA_ID_PROFISSIONAL] ON [dbo].[VACINA_APLICADA] ([id_profissional]);
GO
CREATE INDEX [IX_PRONTUARIO_VACINA_ID_VACINA] ON [dbo].[PRONTUARIO_VACINA] ([id_vacina_aplicada]);
GO
CREATE UNIQUE INDEX [UX_FORNECEDOR_CNPJ] ON [dbo].[FORNECEDOR] ([cnpj]);
GO
CREATE INDEX [IX_ENTRADA_ESTOQUE_ID_FORNECEDOR] ON [dbo].[ENTRADA_ESTOQUE] ([id_fornecedor]);
GO
CREATE INDEX [IX_ENTRADA_ESTOQUE_ITEM_ID_PRODUTO] ON [dbo].[ENTRADA_ESTOQUE_ITEM] ([id_produto]);
GO
CREATE INDEX [IX_LOTE_PRODUTO_ID_PRODUTO] ON [dbo].[LOTE_PRODUTO] ([id_produto]);
GO
CREATE INDEX [IX_MOVIMENTACAO_ID_LOTE] ON [dbo].[MOVIMENTACAO] ([id_lote]);
GO
CREATE INDEX [IX_ENDERECO_ID_USUARIO] ON [dbo].[ENDERECO] ([id_usuario]);
GO
CREATE INDEX [IX_USUARIO_FUNCAO_ID_FUNCAO] ON [dbo].[USUARIO_FUNCAO] ([id_funcao]);
GO
CREATE INDEX [IX_USUARIO_PERMISSAO_ID_PERMISSAO] ON [dbo].[USUARIO_PERMISSAO] ([id_permissao]);
GO
CREATE UNIQUE INDEX [UQ_ANIMAL_MICROCHIP_PREENCHIDO] ON [dbo].[ANIMAL] ([microchip]);
GO
CREATE INDEX [IX_ANIMAL_USUARIO_ID_USUARIO] ON [dbo].[ANIMAL_USUARIO] ([id_usuario]);
GO

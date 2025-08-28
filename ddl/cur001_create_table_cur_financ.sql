CREATE SCHEMA stg  -- staging: bruto
CREATE SCHEMA cur  -- curated: limpo

EXEC sp_rename 'financ$', 'financ_raw'

ALTER SCHEMA stg TRANSFER financ_raw -- Transferindo de um SCHEMA para o outro


CREATE TABLE cur.financ (    
    idParcela              INT             NULL,
    idCompra               INT             NULL,
    codAluno               INT             NULL,
    nomeAluno              NVARCHAR(120)   NULL,
    nomeCurso              NVARCHAR(120)   NULL,
    nomeSerie              NVARCHAR(60)    NULL,
    cd_ano_exercicio       INT             NULL,
    item                   NVARCHAR(120)   NULL,
    vencto                 DATE            NULL,
    vlParcela              DECIMAL(18,2)   NULL,
    vlDescontos            DECIMAL(18,2)   NULL,
    descricaoDescontos     NVARCHAR(200)   NULL,
    vlMulta                DECIMAL(18,2)   NULL,
    vlJuros                DECIMAL(18,2)   NULL,
    vlPago                 DECIMAL(18,2)   NULL,
    situacaoParcela        NVARCHAR(40)    NULL,
    conferePagto           NVARCHAR(40)    NULL,
    tipoResponsavel        NVARCHAR(40)    NULL,
    nomeResponsavel        NVARCHAR(120)   NULL,
    qtDescontos            INT             NULL,
    obs_ajuste             NVARCHAR(200)   NULL,
    vl_desconto_concedido  DECIMAL(18,2)   NULL,
    ListaVlDescontos       NVARCHAR(4000)  NULL,
    qtParcelas             INT             NULL,
    qtMulta                INT             NULL,
    qtJuros                INT             NULL,
    qtPago                 INT             NULL,
    listaNrDocto           NVARCHAR(4000)  NULL
);



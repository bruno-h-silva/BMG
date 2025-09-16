*** Settings ***
Resource    ../resources/base.robot
Variables    ../resources/api.yaml

*** Keywords ***
Gerar boleto de depósito pela API
    [Arguments]     ${valor}    ${vencimento}    ${CPF_CNPJ}
    ${UUID}=        Uuid 4
    
    ${endereco}=    Create Dictionary
    ...    Logradouro=${api.boleto_deposito.logradouro}
    ...    Bairro=${api.boleto_deposito.bairro}
    ...    Cidade=${api.boleto_deposito.cidade}
    ...    UF=${api.boleto_deposito.uf}
    ...    CEP=${api.boleto_deposito.cep}
    
    ${body}=        Create Dictionary
    ...    Valor=${valor}
    ...    Vencimento=${vencimento}
    ...    Nome=${api.boleto_deposito.nome}
    ...    CPF_CNPJ=${CPF_CNPJ}
    ...    Endereco=${endereco}
    ...    SolicitanteId=${UUID}
    ...    Produto=${api.boleto_deposito.produto}
    
    ${headers}=     Create Dictionary   Content-Type=application/json    Authorization=${api.boleto_deposito.auth}
    
    ${response}=    POST    ${api.boleto_deposito.endpoint}    json=${body}    headers=${headers}    expected_status=201
    
    Set Global Variable    ${response}

Gerar fatura de cartão pela API
    [Arguments]    ${valor_cobrado}    ${data_vencimento}    ${data_emissao}    ${cpf_cnpj}
    ${multa}=  Create Dictionary
    ...    tipo_multa=${api.fatura_cartao.tipo_multa}
    
    ${protesto}=  Create Dictionary
    ...    tipo_protesto=${api.fatura_cartao.tipo_protesto}
    
    ${juros}=  Create Dictionary
    ...    tipo_juros=${api.fatura_cartao.tipo_juros}
    
    ${desconto}=  Create Dictionary
    ...    tipo_desconto=${api.fatura_cartao.tipo_desconto}
    
    ${recebimento_divergente}=  Create Dictionary
    ...  tipo_autorizacao_recebimento=${api.fatura_cartao.tipo_autorizacao_recebimento}
    ...  qtd_parciais=${api.fatura_cartao.qtd_parciais}
    ...  tipo_valor_percentual_recebimento=${api.fatura_cartao.tipo_valor_percentual_recebimento}
    ...  valor_percentual_minimo_recebimento=${api.fatura_cartao.valor_percentual_minimo_recebimento}
    ...  valor_percentual_maximo_recebimento=${api.fatura_cartao.valor_percentual_maximo_recebimento}
    
    ${endereco}=  Create Dictionary
    ...  logradouro=${api.fatura_cartao.logradouro}
    ...  bairro=${api.fatura_cartao.bairro}
    ...  cidade=${api.fatura_cartao.cidade}
    ...  uf=${api.fatura_cartao.uf}
    ...  cep=${api.fatura_cartao.cep}
    
    ${pagador}=  Create Dictionary
    ...  cpf_cnpj=${cpf_cnpj}
    ...  nome=${api.fatura_cartao.nome}
    ...  endereco=${endereco}
    
    ${titulo}=  Create Dictionary
    ...  seu_numero=${api.fatura_cartao.seu_numero}
    ...  data_vencimento=${data_vencimento}
    ...  data_emissao=${data_emissao}
    ...  valor_cobrado=${valor_cobrado}
    ...  especie=${api.fatura_cartao.especie}
    ...  qtd_dias_baixa=${api.fatura_cartao.qtd_dias_baixa}
    ...  InstrucaoBoleto=${api.fatura_cartao.InstrucaoBoleto}
    ...  IdentificacaoTituloEmpresa=${api.fatura_cartao.IdentificacaoTituloEmpresa}
    ...  multa=${multa}
    ...  juros=${juros}
    ...  desconto=${desconto}
    ...  protesto=${protesto}
    ...  recebimento_divergente=${recebimento_divergente}
    
    ${convenio}=  Create Dictionary
    ...  codigo_banco=${api.fatura_cartao.codigo_banco}
    ...  codigo_convenio=${api.fatura_cartao.codigo_convenio}
    
    ${sacador_avalista}=  Create Dictionary
    ...  tipo_sacador_avalista=${api.fatura_cartao.tipo_sacador_avalista}
    
    ${body}=  Create Dictionary
    ...  convenio=${convenio}
    ...  pagador=${pagador}
    ...  titulo=${titulo}
    ...  sacador_avalista=${sacador_avalista}
    
    ${headers}=  Create Dictionary    Content-Type=application/json    Authorization=${api.fatura_cartao.auth}    aplicacao=${api.fatura_cartao.aplicacao}
    
    ${response}=    POST    ${api.fatura_cartao.endpoint}    json=${body}    headers=${headers}    expected_status=201
    
    Set Global Variable    ${response}

Gerar boleto de cobrança com multa
    [Arguments]    ${cpf_cnpj}    ${valor_cobrado}    ${data_vencimento}    ${data_emissao}    ${porcentagemvalor_multa}    ${tipo_multa}    #Tipos: Valor_Fixo, Percentual

    ${nosso_numero}=    Numerify    %%%%%%%%%
    
    ${multa}=  Create Dictionary
    ...    tipo_multa=${tipo_multa}
    ...    percentual_multa=${porcentagemvalor_multa}
    ...    qtd_dias_multa=${api.boleto_cobranca.qtd_dias_multa}
    
    ${protesto}=  Create Dictionary
    ...    tipo_protesto=${api.boleto_cobranca.tipo_protesto}
    
    ${juros}=  Create Dictionary
    ...    tipo_juros=${api.boleto_cobranca.tipo_juros}
    
    ${desconto}=  Create Dictionary
    ...    tipo_desconto=${api.boleto_cobranca.tipo_desconto}
    
    ${recebimento_divergente}=  Create Dictionary
    ...  tipo_autorizacao_recebimento=${api.boleto_cobranca.tipo_autorizacao_recebimento}
    ...  qtd_parciais=${api.boleto_cobranca.qtd_parciais}
    ...  tipo_valor_percentual_recebimento=${api.boleto_cobranca.tipo_valor_percentual_recebimento}
    ...  valor_percentual_minimo_recebimento=${api.boleto_cobranca.valor_percentual_minimo_recebimento}
    ...  valor_percentual_maximo_recebimento=${api.boleto_cobranca.valor_percentual_maximo_recebimento}
    
    ${endereco}=  Create Dictionary
    ...  logradouro=${api.boleto_cobranca.logradouro}
    ...  bairro=${api.boleto_cobranca.bairro}
    ...  cidade=${api.boleto_cobranca.cidade}
    ...  uf=${api.boleto_cobranca.uf}
    ...  cep=${api.boleto_cobranca.cep}
    
    ${pagador}=  Create Dictionary
    ...  cpf_cnpj=${cpf_cnpj}
    ...  nome=${api.boleto_cobranca.nome}
    ...  endereco=${endereco}
    
    ${titulo}=  Create Dictionary
    ...  nosso_numero=${nosso_numero}
    ...  seu_numero=${api.boleto_cobranca.seu_numero}
    ...  data_vencimento=${data_vencimento}
    ...  data_emissao=${data_emissao}
    ...  valor_cobrado=${valor_cobrado}
    ...  especie=${api.boleto_cobranca.especie}
    ...  qtd_dias_baixa=${api.boleto_cobranca.qtd_dias_baixa}
    ...  InstrucaoBoleto=${api.boleto_cobranca.InstrucaoBoleto}
    ...  IdentificacaoTituloEmpresa=${api.boleto_cobranca.IdentificacaoTituloEmpresa}
    ...  multa=${multa}
    ...  juros=${juros}
    ...  desconto=${desconto}
    ...  protesto=${protesto}
    ...  recebimento_divergente=${recebimento_divergente}
    
    ${convenio}=  Create Dictionary
    ...  codigo_banco=${api.boleto_cobranca.codigo_banco}
    ...  codigo_convenio=${api.boleto_cobranca.codigo_convenio}
    
    ${sacador_avalista}=  Create Dictionary
    ...  tipo_sacador_avalista=${api.boleto_cobranca.tipo_sacador_avalista}
    
    ${body}=  Create Dictionary
    ...  convenio=${convenio}
    ...  pagador=${pagador}
    ...  titulo=${titulo}
    ...  sacador_avalista=${sacador_avalista}
    
    ${headers}=  Create Dictionary
    ...  Content-Type=application/json
    ...  Authorization=${api.boleto_cobranca.auth}
    ...  aplicacao=${api.boleto_cobranca.aplicacao}
    
    ${response}=  POST  ${api.boleto_cobranca.endpoint}  json=${body}  headers=${headers}  expected_status=201
    
    Set Global Variable    ${response}

Gerar boleto de cobrança com desconto
    [Arguments]    ${cpf_cnpj}    ${valor_cobrado}    ${data_emissao}    ${data_limite_desconto}    ${data_vencimento}    ${desconto}

    ${nosso_numero}=    Numerify    %%%%%%%%%
    
    ${multa}=  Create Dictionary
    ...    tipo_multa=${api.boleto_cobranca.tipo_multa}
    
    ${protesto}=  Create Dictionary
    ...    tipo_protesto=${api.boleto_cobranca.tipo_protesto}
    
    ${juros}=  Create Dictionary
    ...    tipo_juros=${api.boleto_cobranca.tipo_juros}
    
    ${desconto}=  Create Dictionary
    ...    tipo_desconto=${api.boleto_cobranca.tipo_desconto_percentual}
    ...    percentual_desconto=${desconto}
    ...    data_limite_desconto=${data_limite_desconto}
    
    ${recebimento_divergente}=  Create Dictionary
    ...  tipo_autorizacao_recebimento=${api.boleto_cobranca.tipo_autorizacao_recebimento}
    ...  qtd_parciais=${api.boleto_cobranca.qtd_parciais}
    ...  tipo_valor_percentual_recebimento=${api.boleto_cobranca.tipo_valor_percentual_recebimento}
    ...  valor_percentual_minimo_recebimento=${api.boleto_cobranca.valor_percentual_minimo_recebimento}
    ...  valor_percentual_maximo_recebimento=${api.boleto_cobranca.valor_percentual_maximo_recebimento}
    
    ${endereco}=  Create Dictionary
    ...  logradouro=${api.boleto_cobranca.logradouro}
    ...  bairro=${api.boleto_cobranca.bairro}
    ...  cidade=${api.boleto_cobranca.cidade}
    ...  uf=${api.boleto_cobranca.uf}
    ...  cep=${api.boleto_cobranca.cep}
    
    ${pagador}=  Create Dictionary
    ...  cpf_cnpj=${cpf_cnpj}
    ...  nome=${api.boleto_cobranca.nome}
    ...  endereco=${endereco}
    
    ${titulo}=  Create Dictionary
    ...  nosso_numero=${nosso_numero}
    ...  seu_numero=${api.boleto_cobranca.seu_numero}
    ...  data_vencimento=${data_vencimento}
    ...  data_emissao=${data_emissao}
    ...  valor_cobrado=${valor_cobrado}
    ...  especie=${api.boleto_cobranca.especie}
    ...  qtd_dias_baixa=${api.boleto_cobranca.qtd_dias_baixa}
    ...  InstrucaoBoleto=${api.boleto_cobranca.InstrucaoBoleto}
    ...  IdentificacaoTituloEmpresa=${api.boleto_cobranca.IdentificacaoTituloEmpresa}
    ...  multa=${multa}
    ...  juros=${juros}
    ...  desconto=${desconto}
    ...  protesto=${protesto}
    ...  recebimento_divergente=${recebimento_divergente}
    
    ${convenio}=  Create Dictionary
    ...  codigo_banco=${api.boleto_cobranca.codigo_banco}
    ...  codigo_convenio=${api.boleto_cobranca.codigo_convenio}
    
    ${sacador_avalista}=  Create Dictionary
    ...  tipo_sacador_avalista=${api.boleto_cobranca.tipo_sacador_avalista}
    
    ${body}=  Create Dictionary
    ...  convenio=${convenio}
    ...  pagador=${pagador}
    ...  titulo=${titulo}
    ...  sacador_avalista=${sacador_avalista}
    
    ${headers}=  Create Dictionary
    ...  Content-Type=application/json
    ...  Authorization=${api.boleto_cobranca.auth}
    ...  aplicacao=${api.boleto_cobranca.aplicacao}
    
    ${response}=  POST  ${api.boleto_cobranca.endpoint}  json=${body}  headers=${headers}  expected_status=201
    
    Set Global Variable    ${response}
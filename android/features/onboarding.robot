*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App 

*** Variables ***
# massa cenários positivos
${mensagem}         ${onboarding.mensagem}
${url}              ${onboarding.url}
${dicas}            ${onboarding.dicas}

*** Test Cases ***    
CT01 - Validar identificação de cliente sem conta 
    [Tags]     CT-001    SZERO-35    daniel.arruda
    Dado que clico em abra sua conta
    Quando insiro um cpf que não possui conta a ser verificado 
    Então sou redirecionado para tela de Informe seu email                ${mensagem.informe_seu_email}
 
CT02 - Validar E-mail
    [Tags]     CT-002    SZERO-36    daniel.arruda    core
    Dado que informo o email corretamente                                 ${onboarding.email}
    Então sou redirecionado para a tela de Digite seu celular                            ${mensagem.digite_seu_celular} 

CT03 - Validar mensagem de cpf inválido
    [Tags]     CT-003    SZERO-38    daniel.arruda
    Dado que clico em abra sua conta
    Quando informo um cpf                                     ${onboarding.cpf_invalido}
    Então deverá ser exibida uma mensagem de cpf inválido     ${mensagem.cpf_invalido}
 
CT04 - Validar exibição do modal seus dados pessoais
    [Tags]     CT-004    SZERO-37    daniel.arruda
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta 
    E clico em “?”
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais    ${mensagem.pq_inf_cpf_email_cel} 

CT05 - Validar fechar modal Seus dados pessoais pelo botão X
    [Tags]     CT-005    SZERO-43   daniel.arruda
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta 
    E clico em “?”
    E clico no ícone “X”    ${mensagem.pq_inf_cpf_email_cel}
    Entao o modal de Seus dados pessoas deverá ser fechado

CT06 - Validar fechar modal Seus dados pessoais pelo botão entendi
    [Tags]     CT-006    SZERO-47   daniel.arruda
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta 
    E clico em “?”
    E clico no botão “Entendi”    ${mensagem.pq_inf_cpf_email_cel}
    Entao o modal de Seus dados pessoas deverá ser fechado

CT07 - Validar exibição do site do banco central pelo botão Banco Central do Brasil
    [Tags]     CT-007    SZERO-42   daniel.arruda
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta 
    E clico em “?”
    E clico no botão “Banco Central do Brasil”
    E clico na opcao de sempre usar o Chrome
    Entao deverá ser exibido a página do Banco central do Brasil    ${url.url_banco_central}
    
CT09 - Validar exibição do modal de Seus dados pessoas na tela de Digite seu Celular
    [Tags]    CT-009    SZERO-69    daniel.arruda
    Dado que informo o email corretamente       ${onboarding.email}
    E clico em “?”
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais   ${mensagem.pq_inf_cpf_email_cel}

CT10 - Validar identificação de celular com celular inválido
    [Tags]    CT-010    SZERO-70   daniel.arruda
    Dado que informo o email corretamente    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_invalido}
    Então devo visualizar um modal informando que o serviço tá indisponível no momento
    
CT11 - Validar identificação de celular com celular válido
    [Tags]    CT-011    SZERO-71    daniel.arruda    core
    Dado que informo o email corretamente    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_valido}
    E insiro um token SMS                                                                ${onboarding.token_valido}
    Então devo ser redirecionado para a tela de Boas vindas da Duda
    
CT12 - Validar exibição de politica de privacidade e uso do banco bmg
    [Tags]    CT-012    SZERO-72    daniel.arruda
    Dado que informo o email corretamente    ${onboarding.email}
    E clico em “?”
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais    ${mensagem.pq_inf_cpf_email_cel}

CT13 - Validar aceite de politica de privacidade e uso do banco bmg
    [Tags]    CT-013    SZERO-73    daniel.arruda
    Dado que informo o email corretamente     ${onboarding.email}
    E clico em politica de privacidade para aceitar os termos
    Então sou redirecionado para a tela de Digite seu celular                            ${mensagem.digite_seu_celular} 

CT14 - Validar exibição de politica de privacidade e uso do banco bmg sem aceite
    [Tags]    CT-014    SZERO-74    daniel.arruda
    Dado que informo o email corretamente     ${onboarding.email}
    E clico em politica de privacidade e nao aceito os termos
    Então deverá ser exibida a mensagem de Faltaram algumas informações                   ${mensagem.faltaram_informaçoes}  ${mensagem.preencher_todos_campo}

CT15 - Validar aceite de politica de privacidade e uso do banco bmg
    [Tags]    CT-015    SZERO-75    daniel.arruda    core
    Dado que informo o email corretamente     ${onboarding.email}
    E insiro um celular para validar um código de confirmação                             ${onboarding.celular_valido}
    E clico em alterar o celular
    Então sou redirecionado para a tela de Digite seu celular                             ${mensagem.digite_seu_celular}

CT16 - Validar fechar modal de serviço indisponível para celular inválido
    [Tags]    CT-016    SZERO-77   daniel.arruda
    Dado que informo o email corretamente    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_invalido}
    E clico em “OK”
    Então sou redirecionado para a tela de Digite seu celular                            ${mensagem.digite_seu_celular}

CT17 - Validar exibição de politica de privacidade e uso do banco bmg corrigir informações
    [Tags]    CT-017    SZERO-78   daniel.arruda
    Dado que informo o email corretamente     ${onboarding.email}
    E clico em politica de privacidade e nao aceito os termos
    E clico em Ok, vou corrigir
    Então deverá ser exibida a tela de Política de Privacidade e Uso do Banco BMG

CT18 - Validar mensagem de email invalido
    [Tags]    CT-018    SZERO-79   daniel.arruda
    Dado que informe um cpf aleatório
    Quando informo um email                                   ${onboarding.email_invalido}
    Então deverá ser exibida a mensagem de email inválido     ${mensagem.email_invalido}

CT19 - Boas Vindas: COMO DESEJA SER CHAMADO
    [Tags]    CT-019    SZERO-113   daniel.arruda
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    Então visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?    ${mensagem.fala_p_mim_como_te_chamar}
    E o campo de texto aberto para digitação (“Escreva aqui sua mensagem”)              ${mensagem.escreva_aqui_sua_msg}
    
CT20 - Informar um nome válido
    [Tags]    CT-020    SZERO-117   daniel.arruda
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E digito um nome               ${onboarding.nome}        ${mensagem.escreva_aqui_sua_msg}
    Então visualizo a mensagem     ${mensagem.abertura_de_conta}
    E o botão “Ok, estou pronto”
#######VALIDAÇÃO DO CT25 SÓ OCORRE COM PALAVRÕES 
CT21 - Boas Vindas: COMO DESEJA SER CHAMADO – Inicio Cadastro e erro
    [Tags]    CT-021    SZERO-115   daniel.arruda
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E digito um nome              ${onboarding.nome_invalido}        ${mensagem.escreva_aqui_sua_msg}
    Então visualizo a mensagem    ${mensagem.informe_outro_nome}

CT22 - Validar modal de dicas de como tirar uma boa foto dos documentos
    [Tags]    CT-022    SZERO-120   daniel.arruda
    Dado que clico no botão no botão “Ok, estou pronto“     ${onboarding.nome}    ${mensagem.escreva_aqui_sua_msg} 
    Quando um modal de dicas é apresentado na tela          ${mensagem.foto_documento}
    Então eu valido os textos exibidos no modal             ${dicas.tire_o_documento}    ${dicas.local_iluminado}    ${dicas.nao_deixe_o_dedo_aparecer}    ${dicas.dentro_da_validade}    ${dicas.ordem_de_tirar_foto}
    E os dois botões “Começar” e o “X” (fechar)

CT23 - Validar acesso de CPF de um usuário que já possui conta
    [Tags]    CT-023    SZERO-219    daniel.arruda
    Dado que clico em abra sua conta
    Quando informo um cpf                                     ${onboarding.cpf_cadastrado}
    Então é exibida um modal com o texto “Você já é um Cliente :)” – com os botões “Acessar minha conta” e “Voltar”    ${mensagem.cliente_bmg}

CT24 - Validar direcionamento do botão "Acessar minha conta" para usuário que já possui conta
    [tags]    CT-024    SZERO-220    daniel.arruda    core
    Dado que clico em abra sua conta
    Quando informo um cpf                                          ${onboarding.cpf_cadastrado}
    E é exibido um modal com o texto “Você já é um Cliente 🙂”    ${mensagem.cliente_bmg}
    E clico no botão “Acessar minha conta”
    Então sou direcionado para a tela de digitação de senha eletrônica

CT25 - CPF Com Cadastro Iniciado e não Finalizado
    [tags]    CT-025    SZERO-223    daniel.arruda    core
    Dado que clico em abra sua conta
    Quando informo um cpf                                          ${onboarding.cpf_cadastro_iniciado}
    Então é exibida uma Tela “Identificação” – Com o Telefone Celular ou E-mail para selecionar e os botões “Reiniciar Cadastro” e “Continuar”     ${mensagem.telefone_celular}    ${mensagem.msg_email}

CT26 - CPF COM CONTA ABERTA > Voltar
    [tags]    CT-026    SZERO-222    daniel.arruda
    Dado que clico em abra sua conta
    Quando informo um cpf                                          ${onboarding.cpf_cadastrado}
    E é exibido um modal com o texto “Você já é um Cliente 🙂”    ${mensagem.cliente_bmg}
    E clico no botão “Voltar”
    Então sou redirecionado para tela de Informe seu e CPF
 
 CT27 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Como gostaria de ser chamado?
    [tags]    CT-027    SZERO-224    daniel.arruda
    Dado que na tela de identificação e informe um CPF que já tenha iniciado o cadastro    ${onboarding.cpf_continuar_cadastro_nome}    
    Quando escolho receber token por sms
    E insiro um token SMS                                                                  ${onboarding.token_valido}
    Então o chat é exibido do mesmo ponto que parei    ${mensagem.onde_voce_estava}    ${mensagem.onde_voce_parou}

CT28 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Documento de identificação
    [tags]    CT-028    SZERO-225    daniel.arruda    core
    Dado que na tela de identificação e informe um CPF que já tenha iniciado o cadastro    ${onboarding.cpf_dados_pessoais}    
    Quando escolho receber token por sms
    E insiro um token SMS                                                                  ${onboarding.token_valido}
    Então o chat é exibido do mesmo ponto que parei    ${mensagem.onde_voce_estava}    ${mensagem.seu_nome_é}

CT29 - Validar pós onboarding para clientes sem limite de crédito
    [Tags]     CT-029    SZERO-391    vinicius.franca
    Dado que estou na tela de login do Meu BMG
    E acesso o app com um CPF elegível                                    ${onboarding.cpf_sem_limite_credito}    ${onboarding.senha}
    Quando clico no botão “configurar conta” do modal do pós onboarding
    Então sou direcionado para a tela de cadastro de chaves Pix

CT30 - Validar pós onboarding para clientes COM limite de crédito
    [Tags]     CT-030    SZERO-402    vinicius.franca
    Dado que estou na tela de login do Meu BMG
    E acesso o app com um CPF elegível                                    ${onboarding.cpf_com_limite_credito}    ${onboarding.senha}
    Quando clico no botão “configurar conta” do modal do pós onboarding
    Então sou direcionado para a tela de configuração do cartão com a informação do limite

CT31 - Alterar celular no primeiro envio de token
    [Tags]     CT-031    SZERO-2564    riam.capibaribe    core
    Dado que informo o email corretamente     ${onboarding.email}
    E insiro um celular para validar um código de confirmação                             ${onboarding.celular_valido}
    E clico em alterar o celular
    Então sou redirecionado para a tela de Digite seu celular                             ${mensagem.digite_seu_celular}
    E consigo inserir um valor no campo 'celular'    ${onboarding.celular_teste_ct31}

CT32 - Acesso ao cadastro com um novo cliente
    [Tags]     CT-032    SZERO-2565    riam.capibaribe    core
    Dado que informo o email corretamente    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_valido}
    E insiro um token SMS                                                                ${onboarding.token_valido}
    Então devo ser redirecionado para a tela de Boas vindas da Duda
    E visualizo a mensagem  ${mensagem.para_agilizar_abertura}

CT33 - Não deve ser possível reiniciar um cadastro que já aceitou os Termos de Abertura de Conta do Banco BMG
    [Tags]     CT-033    SZERO-2563    matheus.ciuffi    core
    Dado que clico em abra sua conta
    Quando informo um CPF que já aceitou os Termos de Abertura de Conta do Banco BMG
    Então visualizo o modal do token
    E não visualizo a opção para reiniciar meu cadastro

CT34 - Validar reiniciar cadastro
    [Tags]     CT-034    SZERO-355    riam.capibaribe    core
    Dado que informo o cpf para reinicio de cadastro corretamente    ${onboarding.email}
    E insiro um celular para validar um código de confirmação        ${onboarding.celular_valido}
    E insiro um token SMS                                            ${onboarding.token_valido}
    Quando reinicio o cadastro    ${onboarding.email}    ${onboarding.celular_primeiros_digitos}
    Então visualizo a mensagem    ${mensagem.dados_apagados}

CT35 - Validar envio de documento CNH
    [Tags]     CT-035    SZERO-165    riam.capibaribe
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?        ${mensagem.fala_p_mim_como_te_chamar}
    E realizo o envio da CNH    ${onboarding.nome}
    Então visualizo a mensagem    ${mensagem.preciso_saber_como_voce_e}

CT36 - Informar um CEP único
    [Tags]    CT-036    SZERO-354   matheus.ciuffi
    Dado que estou na pergunta “Para continuar, fala para mim o CEP” do fluxo de endereço
    Quando informo um CEP único válido
    E informar o nome do meu “bairro” e “logradouro”
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço

CT37 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Pessoa Politicamente Exposta
    [Tags]     CT-037    SZERO-397    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_pessoa_politicamente_exposta}
    Então visualizo a mensagem     ${mensagem.pessoa_politicamente_exposta}

CT38 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Você nasceu no Brasil?
    [Tags]     CT-038    SZERO-399    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_você_nasceu_no_brasil}
    Então visualizo a mensagem     ${mensagem.voce_nasceu_no_Brasil}

CT39 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Conhecer planos
    [Tags]     CT-039    SZERO-404    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_beneficios}
    Então visualizo a mensagem     ${mensagem.beneficios}
    E visualizo as informações do benefício

CT40 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Você é natural de qual município?
    [Tags]     CT-040    SZERO-412    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_qual_municipio}
    Então visualizo a mensagem     ${mensagem.natural_de_qual_municipio}

CT41 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Órgão emissor documento
    [Tags]     CT-041    SZERO-416    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_qual_orgao_emissor}
    Então visualizo a mensagem     ${mensagem.qual_orgao_emissor}

CT42 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Data de emissão documento
    [Tags]     CT-042    SZERO-417    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_data_emissao}
    Então visualizo a mensagem     ${mensagem.data_emissao_documento} 
 
CT43 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Estado em que foi emitido o documento
    [Tags]     CT-043    SZERO-420    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_estado_emissao}
    Então visualizo a mensagem     ${mensagem.estado_emissor_documento}

CT44 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Endereço
    [Tags]     CT-044    SZERO-385    matheus.ciuffi
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS    ${onboarding.cpf_endereco}
    Então visualizo a mensagem para digitar o CEP     ${ONBOARING_TXT_CEP}


CT45 - Validar PPE e Dados do Documento de Identidade
    [Tags]     CT-045    SZERO-366    riam.capibaribe
    Dado que clico em abra sua conta
    Quando realizo o processo de cadastro até a etapa de 'sou uma pessoa politicamente exposta'    ${onboarding.email}    ${onboarding.celular_valido}    ${preencher_cadastro.como_chamar}    ${preencher_cadastro.cep_cadastro_completo}   ${preencher_cadastro.nome_completo_mae}     ${preencher_cadastro.nome_completo}    ${preencher_cadastro.data_nascimento}    ${preencher_cadastro.renda}    ${preencher_cadastro.n_habilitacao}    ${preencher_cadastro.data_emissao}
    Então visualizo a mensagem     ${mensagem.numero_habilitacao}

CT46 - Validar dados de Renda e Naturalidade
    [Tags]     CT-046    SZERO-363    riam.capibaribe
    Dado que clico em abra sua conta
    Quando realizo o fluxo de onboarding até a etapa de 'Naturalidade e local de Nascimento'   ${onboarding.email}    ${onboarding.celular_valido}    ${preencher_cadastro.como_chamar}    ${preencher_cadastro.cep_cadastro_completo}   ${preencher_cadastro.nome_completo_mae}     ${preencher_cadastro.nome_completo}    ${preencher_cadastro.data_nascimento}    ${preencher_cadastro.renda}
    Então visualizo a mensagem     ${mensagem.pessoa_politicamente_exposta}

CT47 - Validar fluxo de criação de senha
    [Tags]     CT-047    SZERO-371    riam.capibaribe    core
    Dado que clico em abra sua conta
    Quando realizo o fluxo de onboarding até a criação de senha    ${onboarding.email}    ${onboarding.celular_valido}    ${preencher_cadastro.como_chamar}    ${preencher_cadastro.cep_cadastro_completo}   ${preencher_cadastro.nome_completo_mae}     ${preencher_cadastro.nome_completo}    ${preencher_cadastro.data_nascimento}    ${preencher_cadastro.renda}    ${preencher_cadastro.n_habilitacao}    ${preencher_cadastro.data_emissao}
    Então sou direcionado para a tela de 'terminamos'

CT48 - Validar Edições de endereços - (CEP Único)
    [Tags]    CT-048   SZERO-386   matheus.ciuffi
    Dado que estou no fluxo de Endereço do Onboarding
    Quando estiver na tela de revisão do Endereço 
    Então devo conseguir editar os campos já preenchidos.

CT49 - Validar Edições de endereços - (CEP normal)
    [Tags]    CT-049   SZERO-386   matheus.ciuffi
   Dado que estou no fluxo de Endereço do Onboarding cep normal
    Quando estiver na tela de revisão do Endereço 
    Então devo conseguir editar os campos já preenchidos.

CT50 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Qual a sua renda
    [Tags]     CT-050    SZERO-388    riam.capibaribe
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS                     ${onboarding.cpf_renda}
    Então visualizo a mensagem     ${mensagem.qual_sua_renda}

CT51 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Estado em que nasceu?
     [Tags]    CT-051  SZERO-410  matheus.ciuffi
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token sms    ${onboarding.cpf_estado_que_nasceu}
    Então sou direcionado para a pergunta relacionado ao fluxo de “Estado em que nasceu?”

CT-52 - Informar um CEP válido NAO único
    [Tags]     CT-052    SZERO-347    riam.capibaribe
    Dado que clico em abra sua conta
    Quando realizo o processo de cadastro até a etapa de 'dados de endereço'    ${onboarding.email}    ${onboarding.celular_valido}    ${preencher_cadastro.como_chamar}    ${preencher_cadastro.cep_n_unico}
    Então visualizo os dados de endereço

CT-53 - Receber código por e-mail: CPF COM CADASTRO INICIADO E NÃO FINALIZADO
    [Tags]     CT-053    SZERO-2562    riam.capibaribe    core
    Dado que clico em abra sua conta
    Quando realizo a continuação do cadastro validando token via email    ${onboarding.email}    ${onboarding.celular_valido}    ${preencher_cadastro.como_chamar}
    Então visualizo a mensagem     ${mensagem.adorei_te_conhecer}

CT54 - Validar Edições do documentos
    [Tags]    CT-054  SZERO-392  matheus.ciuffi    core
    Dado que estou no fluxo de Documentos do Onboarding 
    Quando estiver na tela de revisão dos Dados Pessoais
    Então devo conseguir editar os campos já preenchidos (Nome Completo, Nome da Mãe, CNH, Data de Nascimento).

CT55 - Validar visualização de pendências cadastradas
    [Tags]     CT-055    SZERO-2634    matheus.ciuffi    core
    Dado que clico em abra sua conta
    Quando retorno ao cadastro com um CPF que possui pendências a serem resolvidas    ${onboarding.cpf_pendenciado_mesa}
    Então visualizo a lista de pendências cadastradas   

CT56 - Validar enviar CEP incorreto no fluxo de Endereço
    [Tags]     CT-056    SZERO-2646    matheus.ciuffi    core
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS      ${onboarding.cpf_ct56}
    E informo um CPF está errado para a Duda    ${onboarding.cep_incorreto}    
    Então a Duda envia uma mensagem informando que o CEP não foi encontrado

CT57 - Validar saiba mais escolha de cartão
    [Tags]     CT-057    SZERO-2639    daniel.arruda    core
    Dado que estou no fluxo de escolher cartões
    Quando visualizo a mensagem "Adorei te conhecer! Agora, você vai escolher o cartão da sua conta digital."
    E seleciono a opcao "Saiba mais" do cartao
    Então visualizo a mensagem                           ${mensagem.sem_anuidade}
    E consigo escolher este cartão através do botão “Quero este cartão”

CT58 - Validar explicação escolha de cartão e escolher cartão
    [Tags]     CT-058    SZERO-2632    matheus.ciuffi    core
    Dado que estou no fluxo de escolher cartões
    Quando visualizo a mensagem "Adorei te conhecer! Agora, você vai escolher o cartão da sua conta digital."
    Então visualizo informações referente ao saiba mais do cartão desejado
    E visualizo a pergunta de qual é o meu CEP

CT59 - Validar ler regulamento em Plano de Benefícios
    [Tags]     CT-059    SZERO-2651    matheus.ciuffi    core
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token SMS      ${onboarding.cpf_ct59}
    E o usuário pode clicar na opção “Ler regulamento”
    Então o sistema exibe uma Tela para mostrar como deve abrir o Documento
    
CT60 - Validar envio de informações de RG erradas
    [Tags]     CT-060    SZERO-2645    riam.capibaribe    core
    Dado que clico em abra sua conta
    Quando realizo o processo de cadastro até a etapa de sou uma pessoa politicamente exposta
    E insiro um valor de documento inválido    ${preencher_cadastro.n_doc_invalido}
    Então visualizo a mensagem     ${mensagem.documento_n_invalido}   
      
CT61 - Validar Sim PPE
    [Tags]     CT-061    SZERO-2643    matheus.ciuffi
    Dado que clico em abra sua conta   
    Quando realizo o processo de cadastro até a etapa de sou uma pessoa politicamente exposta com sim
    E escolho qual minha relação
    Então devo seguir para o fluxo de enviar dados pessoais.

CT62 - Validar cadastro pendente de análise manual
    [Tags]    CT-062    SZERO-2633    riam.capibaribe    core 
    Dado que clico em abra sua conta
    Quando realizo o processo de criação de senha
    Então visualizo a mensagem    ${mensagem.viu_como_foi_facil}

CT63 - Validar senha incorreta no fluxo de Criar Senha
    [Tags]    CT-063    SZERO-2648    matheus.ciuffi
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token sms    ${onboarding.cpf_criar_senha_invalida}
    E visualizo as dicas de segurança
    E digito a senha '123456'    
    Então visualizo a mensagem de senha inválida    ${ONBOARDING_TXT_MSG_SENHA_INVALIDA}

CT64 - Validar cadastro reprovado
    [Tags]    CT-064    SZERO-361    riam.capibaribe    core 
    Dado que clico em abra sua conta
    Quando insiro um cpf de cadastro reprovado    ${onboarding.cpf_conta_reprovada}
    Então visualizo a mensagem    ${mensagem.cadastro_reprovado}
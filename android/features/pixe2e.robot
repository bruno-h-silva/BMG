*** Settings ***
Resource    ../resources/base.robot

Test Setup        Open App
Test Teardown     Close App 

*** Variables ***

${mensagem}         ${pix.mensagem}
${e2e}              ${pix.e2e}

*** Test Cases ***
CT01 - Validar limite de agendamento Pix 
    [Tags]     CT-001    SZERO-139   breno.freitas   core    e2e    agendamentos_pix
    Dado que estou na tela de favorecidos pix                                           ${e2e.cpf_ct01}      ${pix.senha}
    Quando insiro o valor                                                               ${pix.valor_pix_100}
    E clico no toggle Agendar pagamento
    E clico no botão Continuar
    Entao deve exibir o alerta de limite nao disponivel
                                       
CT02 - Validar o comprovante do agendamento após realizar o PIX
    [Tags]     CT-002    SZERO-460   breno.freitas    core    e2e    agendamentos_pix
    Dado que estou na tela Enviar Pix                        ${e2e.cpf_ct02}     ${pix.senha}
    E sigo para a tela de revisão do agendamento com pix     ${pix.valor_pix_7000}
    Então ao finalizar o pix consigo visualizar o comprovante com os dados do agendamento

CT03 - Validar compartilhar o comprovante a partir do extrato da conta corrente
    [Tags]      CT-003   SZERO-2399  breno.freitas   core    e2e    agendamentos_pix
    Dado que estou na tela de agendamento pix        ${e2e.cpf_ct03}      ${pix.senha}     ${pix.valor_pix_agendamento}
    Quando seleciono uma data e realizo o agendamento
    E realizo o agendamento pix retornando para home
    E abro o extrato na aba futuro                    ${EXTRATO_PERIODO_120DIAS}
    Então consigo clicar para compartilhar comprovante

CT04 - Cancelar agendamento sem sucesso
    [Tags]     CT-004    SZERO-463    breno.freitas    core    e2e    agendamentos_pix
    Dado que estou na tela de favorecidos pix                                           ${e2e.cpf_ct04}      ${pix.senha}
    Quando realizo o agendamento com sucesso
    E seleciono o pagamento que agendei                                                ${EXTRATO_PERIODO_120DIAS}
    E clico no botão cancelar
    E digito a senha                                                                   ${pix.senha_errada}
    Então não consigo cancelar o agendamento deste PIX

CT05 - Validar Agendamento sem sucesso
    [Tags]     CT-005   SZERO-459    breno.freitas    core    e2e    agendamentos_pix
    Dado que acessei a funcionalidade de Enviar PIX no app do BMG        ${e2e.cpf_ct05}      ${pix.senha}
    Quando passo um valor acima do meu saldo na conta corrente
    E clico no toggle Agendar pagamento
    E clico no botão Continuar
    E digito minha senha                 ${pix.senha_errada}
    Então não consigo realizar meu agendamento PIX      ${mensagem.msg_senha_incorreta}

CT06 - Cancelar agendamento PIX
    [Tags]     CT-093   SZERO-384    breno.freitas    core    e2e    agendamentos_pix
    Dado que estou na tela de favorecidos pix                           ${e2e.cpf_ct06}      ${pix.senha}     
    Quando realizo o agendamento com sucesso
    E seleciono o pagamento que agendei                                 ${EXTRATO_PERIODO_120DIAS}
    E clico no botão cancelar
    E digito a senha                                                    ${pix.senha}
    Então não vejo mais o agendamento na tela do extrato                ${mensagem.pix_extrato}

CT07 - Não realizar o cadastro da chave E-mail com email em formato incorreto
    [Tags]     CT-007   SZERO-2496   breno.freitas    core    e2e    minhaschaves_pix
    Dado que estou na home do pix com token habilitado                      ${e2e.cpf_ct07}     ${pix.senha}
    Quando clico em 'Ver minhas chaves' sem possuir chaves
    E informo a chave E-mail para cadastro                                   ${pix.chave_email_com_espaco}
    E informo a outra chave Email para cadastro                              ${pix.chave_email_incorreto}
    Então visualizo a mensagem                                               ${mensagem.email_invalido}
    
CT08 - Validar cadastrar chave CPF e realizar exclusao 
    [Tags]     CT-008   SZERO-2401   breno.freitas    core    e2e    minhaschaves_pix
    Dado que estou na home do pix                                    ${e2e.cpf_ct08}           ${pix.senha}
    Quando verifico o card Minhas chaves                             ${mensagem.pix_cadastre_e_gerencie}    ${mensagem.minhas_chaves_pix}
    Entao cadastro uma chave CPF

CT09 - Não realizar a exclusão da chave informando a senha eletrônica incorreta
    [Tags]     CT-009   SZERO-2501   breno.freitas    core    e2e    minhaschaves_pix
    Dado que estou na home do pix com token habilitado                 ${e2e.cpf_ct09}       ${pix.senha}
    Quando clico em 'Ver minhas chaves'
    Quando seleciono uma chave pix
    E clico no botão para excluir chave                                ${pix.senha_errada}
    Então o app não realiza a exclusão da chave selecionada            ${mensagem.senha_invalida}

CT10 - Não realizar o cadastro da chave informando a senha eletrônica incorreta e token incorreto
    [Tags]     CT-010   SZERO-2465   breno.freitas    core    e2e    minhaschaves_pix
    Dado que estou na home do pix com token habilitado                ${e2e.cpf_ct10}        ${pix.senha}
    Quando clico em 'Ver minhas chaves' sem possuir chaves
    E informo a chave CPF para cadastro                               ${pix.e2e_ct10}
    E o cliente informa a senha eletronica incorreta
    Entao o cadastro da chave nao e finalizado com sucesso

CT11 - Não realizar o cadastro da chave Número de Celular informando o SMS incorreto
    [Tags]    CT-011    SZERO-2471    riam.capibaribe    e2e    minhaschaves_pix
    Dado que estou na home do pix com token habilitado            ${e2e.cpf_ct11}    ${pix.senha}
    Quando clico em 'Ver minhas chaves' sem possuir chaves
    E informo a chave celular para cadastro                       
    E clico para confirmar cadastro
    Então confirmo o cadastro                                     ${pix.senha}
    E verifico o alerta de campo obrigatorio                               

 CT12 - Cria e Exclui chave Aleatória 
    [Tags]     CT-012   SZERO-2528  breno.freitas    core    e2e    minhaschaves_pix
    Dado que estou na home do pix                                    ${e2e.cpf_ct12}  ${pix.senha}
    Quando verifico o card Minhas chaves                             ${mensagem.pix_cadastre_e_gerencie}    ${mensagem.minhas_chaves_pix}
    Entao cadastro uma chave Aleatoria

CT13 - Cria e Exclui chave E-mail
    [Tags]    CT-013   SZERO-2533    breno.freitas    core    e2e    minhaschaves_pix
    Dado que estou na home do pix                                    ${e2e.cpf_ct13}  ${pix.senha}
    Quando verifico o card Minhas chaves                             ${mensagem.pix_cadastre_e_gerencie}    ${mensagem.minhas_chaves_pix}
    Entao cadastro uma chave Email

CT14 - Cria e Exclui chave Número de celular 
    [Tags]     CT-014   SZERO-2535  breno.freitas    core     e2e    minhaschaves_pix
    Dado que estou na home do pix                                    ${e2e.cpf_ct14}  ${pix.senha}
    Quando verifico o card Minhas chaves                             ${mensagem.pix_cadastre_e_gerencie}    ${mensagem.minhas_chaves_pix}
    Entao cadastro uma chave Celular
CT15 - Enviar Pix hoje a partir da chave CPF
    [Tags]     CT-015    SZERO-559   breno.freitas    core    e2e    envio_pix
    Dado que estou na tela de favorecidos pix                                      ${e2e.cpf_ct15}          ${pix.senha}
    E informo uma chave pix                                                        
    E informo um valor válido selecionando a forma de pagamento                    ${pix.valor_pix}
    Entao verifico o compartilhamento do comprovante

CT16 - Validar envio de Pix hoje informando agencia e conta
    [Tags]     CT-016    SZERO-563   breno.freitas   core    e2e    envio_pix
    Dado que estou na tela de favorecidos pix                                                   ${e2e.cpf_ct16}          ${pix.senha}
    E seleciono o contato pix com a chave Agencia e Conta cadastrado
    E informo um valor válido selecionando a forma de pagamento                                ${pix.valor_pix}
    Então sou direcionado para a tela de sucesso

CT17 - Realizar o cadastro de contato com o número da conta não condizente ao CPF
    [Tags]     CT-017    SZERO-291   breno.freitas    core    e2e    envio_pix
    Dado que estou na tela de enviar pix com token habilitado                  ${e2e.cpf_ct17}     ${pix.senha}
    Quando seleciono o contato criado com os dados não correspondentes
    Então a solicitação deve ser feita com sucesso                             ${pix.valor_pix_01}
    E o envio e rejeitado e o estorno feito                                    ${mensagem.estorno_pix} 

CT18 - Não permitir realizar o envio do pix sem ativação de token
    [Tags]     CT-018   SZERO-2505   breno.freitas    core    e2e    envio_pix
    Dado que estou na tela de Revisão do Pix                       ${e2e.cpf_ct18}     ${pix.senha}     ${pix.valor_pix}
    Quando clico no botão “Enviar PIX”
    Então não consigo seguir com o envio do pix      

CT19 - Não realizar o envio do pix para contato em que o número da conta não pertence ao CPF
    [Tags]      CT-019   SZERO-2429  breno.freitas    core    e2e    envio_pix
    Dado que estou na tela de enviar pix com token habilitado    ${e2e.cpf_ct19}    ${pix.senha}
    E selecionei um contato pix
    Quando eu clicar no botão "Continua para revisão"
    E envio o pix
    E visualizo a tela de pagamento pix realizado com sucesso
    Então o envio não foi realizado                               ${mensagem.estorno_pix}
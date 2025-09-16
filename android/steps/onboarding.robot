*** Settings ***
Resource    ../resources/base.robot
 
*** Keywords ***
          
#### DADO 
Dado que estou no fluxo de Documentos do Onboarding 
    Dado que clico em abra sua conta
    Quando insiro um cpf que já inicou cadastro validando o token sms    ${onboarding.cpf_editar_dados_pessoais}
Dado que clico no botão no botão “Ok, estou pronto“
    [Arguments]    ${nome}    ${mensagem_escreva_aqui_sua_msg}
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E digito um nome                   ${nome}        ${mensagem_escreva_aqui_sua_msg}
    E clico no botão “Ok, estou pronto”

Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording)
    Dado que informo o email corretamente    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_valido}
    E insiro um token SMS                                                                ${onboarding.token_valido}
    Então devo ser redirecionado para a tela de Boas vindas da Duda

Dado que estou no fluxo de escolher cartões
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?        ${mensagem.fala_p_mim_como_te_chamar}
    E realizo o envio da CNH    ${onboarding.nome}
    Clicar no botao    ${ONBOARDING_BTN_OK_ESTOU_PRONTO} 
    

Dado que estou na pergunta “Para continuar, fala para mim o CEP” do fluxo de endereço
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?        ${mensagem.fala_p_mim_como_te_chamar}
    E realizo o envio da CNH    ${onboarding.nome}
    Clicar no botao    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão

 

Dado que estou no fluxo de Endereço do Onboarding 
    Dado que estou na pergunta “Para continuar, fala para mim o CEP” do fluxo de endereço
    Quando informo um CEP único válido
    E informar o nome do meu “bairro” e “logradouro”
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço

Dado que estou no fluxo de Endereço do Onboarding cep normal
    Dado que estou na pergunta “Para continuar, fala para mim o CEP” do fluxo de endereço
    Quando informo um CEP    ${onboarding.cep}
    E informar o nome do meu “bairro” e “logradouro” cep normal
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço    
Dado que informe um cpf aleatório
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    Dado que clico em abra sua conta
    preenche cadastro cpf        ${CPF_ALEATORIO}

Dado que clico em abra sua conta 
    Abrir a tela de login
    clicar no botao                        ${HOME_BTN_ABRA_SUA_CONTA}

Dado que solicito o envio um código de confirmação para o email    
    [Arguments]    ${cpf}     ${email}
    Dado que clico em abra sua conta
    preenche cadastro cpf                    ${cpf}
    preencher cadastro E-mail                ${email}

Dado que informo o email corretamente
    [Arguments]       ${email}
    ${CPF_ALEATORIO}=     FakerLibrary.CPF
    Dado que clico em abra sua conta
    preenche cadastro cpf                    ${CPF_ALEATORIO}
    preencher cadastro E-mail                ${email}

Dado que na tela de identificação e informe um CPF que já tenha iniciado o cadastro
    [Arguments]  ${cpf}
    Dado que clico em abra sua conta
    preenche cadastro cpf                    ${cpf}

Dado que solicite o envio do token por email
    [Arguments]     ${email}
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório       ${email}

Dado que informo o cpf para reinicio de cadastro corretamente
    [Arguments]     ${email}
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    Dado que clico em abra sua conta
    Set Global Variable    ${CPF_ALEATORIO}
    preenche cadastro cpf                    ${CPF_ALEATORIO}
    preencher cadastro E-mail                ${email}

#### QUANDO

Quando estiver na tela de revisão dos Dados Pessoais
    Verificar se elemento está visível    ${ONBOARDING_TXT_DADOS_PESSOAIS} 
    
Quando informo um CEP único válido
    Pesquisar na Duda    39814-000
Quando informo um CEP     
    [Arguments]    ${cep}
    Pesquisar na Duda com menor intervalo    ${cep}   
Quando clico em "Alterar e-mail"
    alterar email 
Quando informo um cpf
    [Arguments]  ${cpf}
    preenche cadastro cpf             ${cpf}

Quando insiro um cpf que não possui conta a ser verificado    
     ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf             ${CPF_ALEATORIO}

Quando insiro um token e-mail
    [Arguments]     ${token}
    token e-mail                        ${token}
Quando informo um email
    [Arguments]    ${email}
    preencher cadastro E-mail            ${email}

Quando clico em abrir conta
    clicar em abrir conta

Quando clico em reenviar codigo e-mail
    clicar em reenviar codigo e-mail

Quando clico no botão iniciar cadastro
   clicar iniciar cadastro    

Quando escolho receber token por sms
    escolher receber token sms
Quando um modal de dicas é apresentado na tela
    [Arguments]    ${mensagem}
    validar modal    ${ONBOARDING_TXT_MODAL_DICAS}    ${mensagem}

Quando clico no botão “configurar conta” do modal do pós onboarding
    clicar no botao         ${LOGIN_BTN_FECHAR_MODAL}
    Clicar no botao         ${ONBOARDING_BTN_CONFIGURAR_CONTA}

Quando estiver na tela de revisão do Endereço 
    Verificar se elemento está visível    ${ONBIARDING_TXT_MEU_ENDERECO}  

Quando insiro um cpf que já inicou cadastro validando o token SMS
    [Arguments]  ${cpf}
    preenche cadastro cpf             ${cpf}
    Clicar no botao    ${ONBOARDING_BTN_CONTINUAR_CAD}
    token SMS    ${onboarding.token_valido}
    Clicar no botao    ${ONBOARDING_BTN_CONTINUAR}

Quando insiro um cpf de cadastro reprovado
    [Arguments]  ${cpf}
    preenche cadastro cpf             ${cpf}

Quando retorno ao cadastro com um CPF que possui pendências a serem resolvidas
    [Arguments]  ${cpf}
    preenche cadastro cpf             ${cpf}
    token SMS Confirmar    ${onboarding.token_valido}

Quando informo um CPF que já aceitou os Termos de Abertura de Conta do Banco BMG
    preenche cadastro cpf    ${onboarding.cpf_termos_aceite_ok}

Quando reinicio o cadastro
    [Arguments]  ${email}    ${digitos_celular}
    Sleep    5
    Terminate Application    ${PACKAGE}
    Activate Application     ${PACKAGE}
    Dado que clico em abra sua conta
    preenche cadastro cpf        ${CPF_ALEATORIO}
    Clicar no botao      ${ONBOARDING_BTN_REINCIAR_CAD}
    Clicar no botao      ${ONBOARDING_BTN_ACEITAR_R_CAD}
    Inserir texto        ${ONBOARDING_INPUT_R_CAD_EMAIL}    ${email}
    Clicar no botao      ${ONBOARDING_BTN_CONTINUAR_CELULAR}
    Inserir texto        ${ONBOARDING_INPUT_R_CAD_CELULAR}    ${digitos_celular}
    Clicar no botao      ${ONBOARDING_BTN_CONT_R_CAD}  

Quando realizo o fluxo de onboarding até a criação de senha
    [Arguments]     ${email}    ${celular_valido}    ${como_chamar}    ${cep}    ${nome_mae}    ${nome_completo}    ${data_nascimento}   ${renda}    ${n_habilitacao}    ${data_emissao}
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail    ${email}
    preencher cadastro celular validando token SMS    ${celular_valido}
    E realizo o envio da CNH    ${como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão
    responder cadastro    ${mensagem.me_informa_o_cep}    ${cep}
    responder 'sim' na etapa de Cadastro    ${mensagem.confirma_endereco}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_numero}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_complemento}
    Verificar se elemento está visível    ${ONBOARDING_BOLHA_LAYOUT}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    responder cadastro    ${mensagem.nome_mae}    ${nome_mae}
    responder cadastro    ${mensagem.nome_completo}    ${nome_completo}
    responder cadastro    ${mensagem.data_nascimento}    ${data_nascimento} 
    responder cadastro    ${mensagem.qual_sua_renda}    ${renda} 
    responder cadastro selecionando opção    ${mensagem.ocupacao_profisional}    ${ONBOARDING_OPTION_AUTONOMO}  
    responder 'sim' na etapa de Cadastro     ${mensagem.voce_nasceu_no_Brasil}
    responder cadastro selecionando opção    ${mensagem.qual_estado_nasceu}    ${ONBOARDING_OPTION_ACRE}
    responder cadastro selecionando opção    ${mensagem.natural_de_qual_municipio}    ${ONBOARDING_OPTION_CAMPINAS}
    responder 'não' na etapa de Cadastro    ${mensagem.pessoa_politicamente_exposta}
    responder cadastro    ${mensagem.numero_habilitacao}    ${n_habilitacao}
    responder cadastro selecionando opção    ${mensagem.qual_orgao_emissor}    ${ONBOARDING_OPTION_AERONAUTICA}
    responder cadastro    ${mensagem.data_emissao_documento}    ${data_emissao}
    responder cadastro selecionando opção    ${mensagem.estado_emissor_documento}    ${ONBOARDING_OPTION_ACRE}
    prosseguir com mensagens sem interação    ${mensagem.beneficios}
    prosseguir com mensagens sem interação    ${mensagem.dados_pessoais}
    prosseguir com mensagens sem interação    ${mensagem.termos_de_adesao}
    verificar se os termos são exibidos
    Verificar se elemento está visível    ${ONBOARDING_TERMOS_WHATSAPP}
    Clicar no botao    ${ONBOARDING_ACEITO_OS_TERMOS}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    Clicar no botao    ${ONBOARDING_BTN_ENTENDI}
    cadastrar/confirmar senha
    cadastrar/confirmar senha


Quando realizo o processo de cadastro até a etapa de 'sou uma pessoa politicamente exposta'
    [Arguments]     ${email}    ${celular_valido}    ${como_chamar}    ${cep}    ${nome_mae}    ${nome_completo}    ${data_nascimento}   ${renda}    ${n_habilitacao}    ${data_emissao}
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail    ${email}
    preencher cadastro celular validando token SMS    ${celular_valido}
    E realizo o envio da CNH    ${como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão
    responder cadastro    ${mensagem.me_informa_o_cep}    ${cep}
    responder 'sim' na etapa de Cadastro    ${mensagem.confirma_endereco}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_numero}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_complemento}
    Verificar se elemento está visível    ${ONBOARDING_BOLHA_LAYOUT}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    responder cadastro    ${mensagem.nome_mae}    ${nome_mae}
    responder cadastro    ${mensagem.nome_completo}    ${nome_completo}
    responder cadastro    ${mensagem.data_nascimento}    ${data_nascimento} 
    responder cadastro    ${mensagem.qual_sua_renda}    ${renda} 
    responder cadastro selecionando opção    ${mensagem.ocupacao_profisional}    ${ONBOARDING_OPTION_AUTONOMO}  
    responder 'sim' na etapa de Cadastro     ${mensagem.voce_nasceu_no_Brasil}
    responder cadastro selecionando opção    ${mensagem.qual_estado_nasceu}    ${ONBOARDING_OPTION_ACRE}
    responder cadastro selecionando opção    ${mensagem.natural_de_qual_municipio}    ${ONBOARDING_OPTION_CAMPINAS}
    responder 'não' na etapa de Cadastro    ${mensagem.pessoa_politicamente_exposta}

Quando realizo o fluxo de onboarding até a etapa de 'Naturalidade e local de Nascimento'
    [Arguments]     ${email}    ${celular_valido}    ${como_chamar}    ${cep}    ${nome_mae}    ${nome_completo}    ${data_nascimento}   ${renda}
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail    ${email}
    preencher cadastro celular validando token SMS    ${celular_valido}
    E realizo o envio da CNH    ${como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão
    responder cadastro    ${mensagem.me_informa_o_cep}    ${cep}
    responder 'sim' na etapa de Cadastro    ${mensagem.confirma_endereco}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_numero}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_complemento}
    Verificar se elemento está visível    ${ONBOARDING_BOLHA_LAYOUT}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    responder cadastro    ${mensagem.nome_mae}    ${nome_mae}
    responder cadastro    ${mensagem.nome_completo}    ${nome_completo}
    responder cadastro    ${mensagem.data_nascimento}    ${data_nascimento} 
    responder cadastro    ${mensagem.qual_sua_renda}    ${renda} 
    responder cadastro selecionando opção    ${mensagem.ocupacao_profisional}    ${ONBOARDING_OPTION_AUTONOMO}  
    responder 'sim' na etapa de Cadastro     ${mensagem.voce_nasceu_no_Brasil}
    responder cadastro selecionando opção    ${mensagem.qual_estado_nasceu}    ${ONBOARDING_OPTION_ACRE}
    responder cadastro selecionando opção    ${mensagem.natural_de_qual_municipio}    ${ONBOARDING_OPTION_CAMPINAS}

Quando realizo o processo de cadastro até a etapa de 'dados de endereço'
    [Arguments]     ${email}    ${celular_valido}    ${como_chamar}    ${cep}
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail    ${email}
    preencher cadastro celular validando token SMS    ${celular_valido}
    E realizo o envio da CNH    ${como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão
    responder cadastro    ${mensagem.me_informa_o_cep}    ${cep}
    responder 'sim' na etapa de Cadastro    ${mensagem.confirma_endereco}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_numero}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_complemento}


Quando realizo a continuação do cadastro validando token via email
    [Arguments]     ${email}    ${celular_valido}    ${como_chamar}
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail    ${email}
    preencher cadastro celular validando token SMS    ${celular_valido}
    E realizo o envio da CNH    ${como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    E visualizo a mensagem    ${mensagem.adorei_te_conhecer}
    continuar cadastro validando token via email    ${CPF_ALEATORIO}
Quando visualizo a mensagem "Adorei te conhecer! Agora, você vai escolher o cartão da sua conta digital."
    Verificar se elemento está visível    ${ONBOARDING_TXT_AGORA_ESCOLHA_CARTAO}
    Clicar no botao com sleep   ${ONBOARDING_BTN_OK_ESTOU_PRONTO}    35 

Quando realizo o processo de cadastro até a etapa de sou uma pessoa politicamente exposta
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail        ${onboarding.email}
    preencher cadastro celular validando token SMS    ${onboarding.celular_valido}
    E realizo o envio da CNH    ${preencher_cadastro.como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão
    responder cadastro    ${mensagem.me_informa_o_cep}    ${preencher_cadastro.cep_cadastro_completo}
    responder 'sim' na etapa de Cadastro    ${mensagem.confirma_endereco}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_numero}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_complemento}
    Verificar se elemento está visível    ${ONBOARDING_BOLHA_LAYOUT}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    responder cadastro    ${mensagem.nome_mae}   ${preencher_cadastro.nome_completo_mae}
    responder cadastro    ${mensagem.nome_completo}     ${preencher_cadastro.nome_completo}
    responder cadastro    ${mensagem.data_nascimento}    ${preencher_cadastro.data_nascimento}} 
    responder cadastro    ${mensagem.qual_sua_renda}    ${preencher_cadastro.renda}
    responder cadastro selecionando opção    ${mensagem.ocupacao_profisional}    ${ONBOARDING_OPTION_AUTONOMO}  
    responder 'sim' na etapa de Cadastro     ${mensagem.voce_nasceu_no_Brasil}
    responder cadastro selecionando opção    ${mensagem.qual_estado_nasceu}    ${ONBOARDING_OPTION_ACRE}
    responder cadastro selecionando opção    ${mensagem.natural_de_qual_municipio}    ${ONBOARDING_OPTION_CAMPINAS}
    responder 'não' na etapa de Cadastro    ${mensagem.pessoa_politicamente_exposta}


Quando realizo o processo de cadastro até a etapa de sou uma pessoa politicamente exposta com sim
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail        ${onboarding.email}
    preencher cadastro celular validando token SMS    ${onboarding.celular_valido}
    E realizo o envio da CNH    ${preencher_cadastro.como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão
    responder cadastro    ${mensagem.me_informa_o_cep}    ${preencher_cadastro.cep_cadastro_completo}
    responder 'sim' na etapa de Cadastro    ${mensagem.confirma_endereco}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_numero}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_complemento}
    Verificar se elemento está visível    ${ONBOARDING_BOLHA_LAYOUT}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    responder cadastro    ${mensagem.nome_mae}   ${preencher_cadastro.nome_completo_mae}
    responder cadastro    ${mensagem.nome_completo}     ${preencher_cadastro.nome_completo}
    responder cadastro    ${mensagem.data_nascimento}    ${preencher_cadastro.data_nascimento}} 
    responder cadastro    ${mensagem.qual_sua_renda}    ${preencher_cadastro.renda}
    responder cadastro selecionando opção    ${mensagem.ocupacao_profisional}    ${ONBOARDING_OPTION_AUTONOMO}  
    responder 'sim' na etapa de Cadastro     ${mensagem.voce_nasceu_no_Brasil}
    responder cadastro selecionando opção    ${mensagem.qual_estado_nasceu}    ${ONBOARDING_OPTION_ACRE}
    responder cadastro selecionando opção    ${mensagem.natural_de_qual_municipio}    ${ONBOARDING_OPTION_CAMPINAS}
    responder 'sim' na etapa de Cadastro    ${mensagem.pessoa_politicamente_exposta}

Quando realizo o processo de criação de senha
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    preenche cadastro cpf    ${CPF_ALEATORIO}
    preencher cadastro E-mail    ${onboarding.email}
    preencher cadastro celular validando token SMS    ${onboarding.celular_valido}
    E realizo o envio da CNH    ${preencher_cadastro.como_chamar}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    prosseguir com mensagens sem interação    ${mensagem.adorei_te_conhecer}
    selecionar modelo de cartão
    responder cadastro    ${mensagem.me_informa_o_cep}    ${preencher_cadastro.cep_n_unico}
    responder 'sim' na etapa de Cadastro    ${mensagem.confirma_endereco}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_numero}
    responder 'não' na etapa de Cadastro    ${mensagem.endereco_tem_complemento}
    Verificar se elemento está visível    ${ONBOARDING_BOLHA_LAYOUT}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    responder cadastro    ${mensagem.nome_mae}    ${preencher_cadastro.nome_completo_mae}
    responder cadastro    ${mensagem.nome_completo}    ${preencher_cadastro.nome_completo}
    responder cadastro    ${mensagem.data_nascimento}    ${preencher_cadastro.data_nascimento} 
    responder cadastro    ${mensagem.qual_sua_renda}    ${preencher_cadastro.renda} 
    responder cadastro selecionando opção    ${mensagem.ocupacao_profisional}    ${ONBOARDING_OPTION_AUTONOMO}  
    responder 'sim' na etapa de Cadastro     ${mensagem.voce_nasceu_no_Brasil}
    responder cadastro selecionando opção    ${mensagem.qual_estado_nasceu}    ${ONBOARDING_OPTION_ACRE}
    responder cadastro selecionando opção    ${mensagem.natural_de_qual_municipio}    ${ONBOARDING_OPTION_CAMPINAS}
    responder 'não' na etapa de Cadastro    ${mensagem.pessoa_politicamente_exposta}
    responder cadastro    ${mensagem.numero_habilitacao}    ${preencher_cadastro.n_habilitacao}
    responder cadastro selecionando opção    ${mensagem.qual_orgao_emissor}    ${ONBOARDING_OPTION_AERONAUTICA}
    responder cadastro    ${mensagem.data_emissao_documento}    ${preencher_cadastro.data_emissao}
    responder cadastro selecionando opção    ${mensagem.estado_emissor_documento}    ${ONBOARDING_OPTION_ACRE}
    prosseguir com mensagens sem interação    ${mensagem.beneficios}
    prosseguir com mensagens sem interação    ${mensagem.dados_pessoais}
    prosseguir com mensagens sem interação    ${mensagem.termos_de_adesao}
    verificar se os termos são exibidos
    Verificar se elemento está visível    ${ONBOARDING_TERMOS_WHATSAPP}
    Clicar no botao    ${ONBOARDING_ACEITO_OS_TERMOS}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    Clicar no botao    ${ONBOARDING_BTN_ENTENDI}
    cadastrar/confirmar senha
    cadastrar/confirmar senha    
### E

E informo um CPF está errado para a Duda
    [Arguments]    ${cep_incorreto}
    Pesquisar na Duda com menor intervalo    ${cep_incorreto}  

E informar o nome do meu “bairro” e “logradouro”
    Clicar no botao com sleep    ${ONBOARDING_BTN_SIM}     4
    Pesquisar na Duda com menor intervalo    "Teste"
    Pesquisar na Duda com menor intervalo   "Teste"
    Clicar no botao com sleep    ${ONBOARDING_BTN_SIM}    4
    Pesquisar na Duda com menor intervalo   "123"
    Clicar no botao com sleep    ${ONBOARDING_BTN_SIM}     4
    Pesquisar na Duda com menor intervalo    "Teste"

E informar o nome do meu “bairro” e “logradouro” cep normal
    Clicar no botao com sleep    ${ONBOARDING_BTN_SIM}     4
    Clicar no botao com sleep    ${ONBOARDING_BTN_SIM}     4
    Pesquisar na Duda com menor intervalo    "200"
    Clicar no botao com sleep    ${ONBOARDING_BTN_SIM}     4
    Pesquisar na Duda com menor intervalo   "Teste"

E clico em “OK”
    Então deverá ser exibido um modal informando que o “Token inserido incorreto! “
    E clico em “OK, Entendi”

E clico em “OK, Entendi”
    clicar no botao                      ${ONBOARDING_BTN_OK_TOKEN}

E clico no botão “Banco Central do Brasil”
    clicar no botao                      ${ONBOARDING_BTN_BANCO_CENTRAL}

E clico em “?”
    clicar no botao                      ${ONBOARDING_BTN_?}
E clico na opcao de sempre usar o Chrome
    ${elemento}    Set Variable    ${ONBOARDING_BTN_SELECIONAR_CHROME}
    FOR    ${INDEX}    IN RANGE    1    5
        Sleep    1s
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            Click Element    ${elemento}
            Click Element    ${ONBOARDING_BTN_SEMPRE_USAR_CHROME}
            Exit For Loop
        END
    END

E clico no ícone “X”
    [Arguments]    ${mensagem}
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais    ${mensagem}
    botao fechar dados

E clico no botão “Entendi”
    [Arguments]    ${mensagem}
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais    ${mensagem}
    botao entendi   
E clico em “Continuar”
    E clico em “OK, Entendi”

E o botão “Ok, estou pronto”
    verifica botao "Ok, estou pronto"

E digito um nome
    [Arguments]   ${nome}    ${mensagem}
    digito um nome                       ${nome}    ${mensagem}

E insiro um token SMS
    [Arguments]     ${token}
    token SMS                            ${token}    
E clico no botão “Voltar”
    clicar no botao    ${ONBOARDING_BTN_VOLTAR}    

E clico em politica de privacidade para aceitar os termos     
    aceitar termos de privacidade
E clico em politica de privacidade e nao aceito os termos
    nao aceitar termos de privacidade
E clico em Ok, vou corrigir
    clicar no botao                    ${ONBOARDING_BTN_FECHAR}

E o campo de texto aberto para digitação (“Escreva aqui sua mensagem”)
    [Arguments]    ${input}
    texto aberto para digitação        ${input}

E clico no botão “Ok, estou pronto”
    clicar no botao    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}

 E os dois botões “Começar” e o “X” (fechar)
     Verificar se elemento está visível    ${ONBOARDING_BTN_FECHAR}
     Verificar se elemento está visível    ${ONBOARDING_BTN_COMECAR}

E é exibido um modal com o texto “Você já é um Cliente 🙂”
    [Arguments]    ${mensagem}
    validar modal    ${ONBOARDING_TXT_JA_E_CLIENTE_BMG}    ${mensagem}

E visualizo a mensagem "Adorei te conhecer! Agora, você vai escolher o cartão da sua conta digital."
    Verificar se elemento está visível    ${ONBOARDING_TXT_AGORA_ESCOLHA_CARTAO}
    
E continuo cadastro ate ponto de documento
    [Arguments]    ${nome}    ${mensagem_escreva_aqui_sua_msg}
    E digito um nome               ${nome}        ${mensagem_escreva_aqui_sua_msg}
    E clico no botão “Ok, estou pronto”
E consigo escolher este cartão através do botão “Quero este cartão”
    Clicar no botao    ${ONBOARDING_BTN_QUERO_ESTE_CARTAO} 

E aparece mensagem seu nome é
    [Arguments]    ${mensagem}
    Validar mensagem    ${mensagem}

E clico em alterar o celular
    clicar no botao    ${ONBOARDING_BTN_ALTERAR_CELULAR}

E consigo inserir um valor no campo 'celular'
    [Arguments]    ${cel}
    Clear Text    ${ONBOARDING_INPUT_CELULAR}
    Inserir texto    ${ONBOARDING_INPUT_CELULAR}   ${cel}    

E insiro um celular para validar um código de confirmação
    [Arguments]    ${cel}
    Verificar se elemento está visível   ${ONBOARDING_INPUT_CELULAR}
    Input Text                           ${ONBOARDING_INPUT_CELULAR}    ${cel}
    clicar no botao                      ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
    clicar no botao                      ${ONBOARDING_BTN_CONTINUAR_CELULAR}


#E insiro um celular para validar um código de confirmação 
#    [Arguments]    ${cel}
#    Verificar se elemento está visível   ${ONBOARDING_INPUT_CELULAR}
#    Input Text                           ${ONBOARDING_INPUT_CELULAR}    ${cel}
 #   clicar no botao                      ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
#    clicar no botao                      ${ONBOARDING_BTN_CONTINUAR_CELULAR}
    

E clico no botão “Acessar minha conta”
    clicar no botao    ${ONBOARDING_BTN_ACESSAR_CONTA}

E acesso o app com um CPF elegível
    [Arguments]             ${cpf}    ${senha}
    Fazer login             ${cpf}    ${senha}
    
E não visualizo a opção para reiniciar meu cadastro
    Verificar se elemento não está visível   ${ONBOARDING_BTN_REINCIAR_CAD}

E visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?
    [Arguments]    ${mensagem}
    como gostaria de ser chamado        ${mensagem}    

E realizo o envio da CNH
    [Arguments]   ${name}
    Inserir texto    ${ONBOARDING_INPUT_DUDA}    ${name}
    Clicar no botao    ${ONBOARDING_BTN_ENVIAR}
    Clicar no botao    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}
    Clicar no botao    ${ONBOARDING_BTN_COMECAR}
    Clicar no botao    ${ONBOARDING_BTN_FOTO}
    Clicar no botao    ${ONBOARDING_BTN_S_ENVIAR}

E escolho qual minha relação
    Clicar no botao    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}  
    Clicar no botao    ${ONBOARDING_BTN_CONFIRMAR_SELECT_BOX}

E visualizo as informações do benefício
    Verificar se elemento está visível    ${ONBOARDING_LAYOUT_INFO_BENEFICIOS}  

E visualizo a pergunta de qual é o meu CEP
    Verificar se elemento está visível    ${ONBOARDING_TXT_CEP} 
E o usuário pode clicar na opção “Ler regulamento”
    Clicar no botao    ${ONBOARDING_LER_REGULAMENTO}

E insiro um valor de documento inválido
    [Arguments]    ${n_doc}
    responder cadastro    ${mensagem.numero_habilitacao}    ${n_doc}

E visualizo as dicas de segurança
    Clicar no botao    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}  
    Verificar se o texto está visível    ${ONBOARDING_TXT_DICAS_SEGURANCA}
    Clicar no botao    ${ONBOARDING_BTN_ENTENDI}    

E digito a senha '123456'
    Repeat Keyword    2    digitar a senha '123456' 2x

E seleciono a opcao "Saiba mais" do cartao
    Clicar no elemento    ${ONBOADING_OPCAO_SAIBA_MAIS_CARTAO}

 #### ENTÃO
 #Então visualizo novamente o chat da duda     
 Então o sistema exibe uma Tela para mostrar como deve abrir o Documento
    Sleep    2
    ${elemento}    Set Variable    ${ONBOARDING_BTN_SELECIONAR_DRIVE}
    FOR    ${INDEX}    IN RANGE    1    5
        Sleep    1s
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            Click Element    ${elemento}
            Click Element    ${ONBOARDING_BTN_SEMPRE_USAR_CHROME}
            Exit For Loop
        END
    END
    Verificar se elemento está visível   ${ONBOARDING_PDF_VIEW}

 Então devo seguir para o fluxo de enviar dados pessoais.
    Verificar se elemento está visível   ${ONBOARDING_INPUT_DUDA}  

 Então visualizo informações referente ao saiba mais do cartão desejado  
    selecionar modelo de cartão
 Então a Duda envia uma mensagem informando que o CEP não foi encontrado
    Verificar se elemento está visível    ${ONBOARDING_TXT_CEP_NÃO_ENCONTRADO}

 Então visualizo a lista de pendências cadastradas 
    Verificar se elemento está visível    ${ONBOARDING_TXT_PQ_INF_DADOS}
    Verificar se elemento está visível    ${ONBOARDING_TXT_PENDENDICIAS}         
 Então devo conseguir editar os campos já preenchidos (Nome Completo, Nome da Mãe, CNH, Data de Nascimento).
    Clicar no botao    ${ONBOARDING_BTN_EDITAR_NOME}
    Pesquisar na Duda com menor intervalo    "Teste nome"
    Clicar no botao    ${ONBOARDING_BTN_EDITAR_DATA_NASC}
    Pesquisar na Duda com menor intervalo    "15102000"


Então visualizo a mensagem de senha inválida 
    [Arguments]    ${txt_msg_erro}
    Verificar se o texto está visível    ${txt_msg_erro}

 Então sou direcionado para a pergunta relacionado ao fluxo de “Estado em que nasceu?”
    Verificar se elemento está visível    ${TXT_ESTADO_QUE_NASCEU} 
Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço
    Verificar se elemento está visível    ${ONBIARDING_TXT_MEU_ENDERECO}      
 Então visualizo o modal do token
    Verificar se elemento está visível    ${ONBOARDING_TXT_SEGURANCA} 

 Então deverá ser exibida a mensagem de Faltaram algumas informações
    [Arguments]    ${titulo}    ${subtitulo}
    Swipe Up to element                     ${ONBOARDING_TXT_TITULO}
    Verificar se elemento está visível      ${ONBOARDING_TXT_TITULO} 
    Element Text Should Be                  ${ONBOARDING_TXT_TITULO}       ${titulo}       
    Element Text Should Be                  ${ONBOARDING_TXT_SUBTITULO}    ${subtitulo}

Então devo ser redirecionado para a tela de Boas vindas da Duda
    Verificar se elemento está visível    ${ONBOARDING_BTN_INICIAR_CADASTRO}

Então deverá ser exibido um modal informando que o “Token inserido incorreto! “
    Verificar se elemento está visível   ${ONBOARDING_TXT_INVALIDO}

Então o modal deverá ser fechado
    Page Should Not Contain Element      ${ONBOARDING_BTN_OK_TOKEN} 
    
Então sou redirecionado para tela de Informe seu email
    [Arguments]    ${mensagem}
    Verificar se elemento está visível       ${CAD_INPUT_EMAIL}                   
    Page Should Contain Text                 ${mensagem}
    Page Should Contain Element              ${CAD_INPUT_EMAIL}
    
Então sou redirecionado para a tela de Digite seu celular
    [arguments]    ${mensagem}
    Wait Until Element Is Visible        ${CAD_TEXT_FONE}       
    Page Should Contain Text                  ${mensagem}
 
Entao devo visualizar um modal informando a necessidade de informar os dados pessoais
    [Arguments]    ${mensagem}
    Verificar se elemento está visível   ${ONBOARDING_TXT_PQ_INF_DADOS}
    Element Should Contain Text          ${ONBOARDING_TXT_PQ_INF_DADOS}   ${mensagem} 

Entao o modal de Seus dados pessoas deverá ser fechado
    Verificar se elemento está visível   ${LOGIN_INPUT_CPF}
    
Entao deverá ser exibido a página do Banco central do Brasil
    [Arguments]    ${url}
    Verificar se elemento está visível    ${URL_BANCO_CENTRAL_BRASIL}
    Element Should Contain Text           ${URL_BANCO_CENTRAL_BRASIL}    ${url}

Entao deverá ser exibido um modal contendo algumas informações sobre o reenvio do código.
    [Arguments]    ${reenviar_codigo}
    Verificar se elemento está visível     ${ONBOARDING_TXT_TITULO}
    Element Text Should Be                 ${ONBOARDING_TXT_TITULO}    ${reenviar_codigo}

Então devo visualizar um modal informando que o serviço tá indisponível no momento
    Verificar se elemento está visível    ${ONBOARDING_TXT_INVALIDO}
    
Então deverá ser exibida a tela de Política de Privacidade e Uso do Banco BMG
    Verificar se elemento está visível   ${ONBOARDING_BTN_CONTINUAR_PRIVACID}

Então deverá ser exibida a mensagem de email inválido
    [Arguments]    ${mensagem}
    # Wait Until Page Contains                    ${mensagem}    timeout=40s
    Page Should Contain Text                    ${mensagem}   

Então visualizo a mensagem
    [Arguments]    ${mensagem}
    Verificar se o texto está visível    ${mensagem}

Então visualizo o saldo da conta corrente
    Sleep    7s
    Verificar se elemento está visível    ${DUDA_TXT_SALDO_CONTA_CORRENTE}

Então visualizo o extrato cartão
    Sleep    7s
    Verificar se elemento está visível    ${DUDA_TXT_EXTRATO_CARTAO}

Então visualizo a mensagem de melhor dia de compra
    Sleep    7s
    Verificar se elemento está visível    ${DUDA_TXT_FAQ_MELHOR_DIA_COMPRAS}

Então sou redirecionado para a funcionalidade de investimentos
    Sleep    7s
    Verificar se elemento está visível    ${DUDA_TXT_INVESTIMENTOS}

Então devo conseguir editar os campos já preenchidos.
    Clicar no botao    ${ONBOARDING_BTN_EDT_LOGRADOURO}   
    Pesquisar na Duda com menor intervalo    "teste"
    Verificar se elemento está visível    ${ONBOARDING_BTN_TUDO_CERTO}

Então visualizo a mensagem para digitar o CEP
    [Arguments]    ${element}
    Verificar se elemento está visível    ${element}

Então é exibida um modal com o texto “Você já é um Cliente :)” – com os botões “Acessar minha conta” e “Voltar”
    [Arguments]    ${mensagem}
    validar modal    ${ONBOARDING_TXT_JA_E_CLIENTE}       ${mensagem}

Então é exibida uma Tela “Identificação” – Com o Telefone Celular ou E-mail para selecionar e os botões “Reiniciar Cadastro” e “Continuar”
    [Arguments]   ${telefone}    ${email}
    validar elemento e texto    ${ONBOARDING_BTN_CONTINUAR_CAD}    ${telefone}    ${email}

Então eu valido os textos exibidos no modal
    [Arguments]    ${documento}    ${local}    ${dedo}    ${validade}   ${ordem}
    validar textos exibidos no modal    ${documento}    ${local}    ${dedo}    ${validade}   ${ordem}

Então visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?
    [Arguments]    ${mensagem}
    como gostaria de ser chamado        ${mensagem}

Então sou direcionado para a tela de digitação de senha eletrônica
    Verificar se elemento está visível   ${LOGIN_INPUT_SENHA}   

Então o chat é exibido do mesmo ponto que parei
    [Arguments]    ${parou_aqui}    ${onde_voce_estava}
    chat é exibido do mesmo ponto que parei        ${parou_aqui}    ${onde_voce_estava}

Então sou direcionado para a tela de cadastro de chaves Pix
    Clicar no botao                       ${ONBOARDING_BTN_SETA_PROSSEGUIR}
    Clicar no botao                       ${ONBOARDING_BTN_VIA_CHAVE_PIX}
    Clicar no botao                       ${ONBOARDING_BTN_GERAR_CHAVE_PIX} 
    Verificar se elemento está visível    ${ONBOARDING_TXT_ESCOLHA_TIPO_CHAVE}

Então sou direcionado para a tela de configuração do cartão com a informação do limite
    Verificar se elemento está visível com tempo de espera    ${ONBOARDING_TXT_TEM_LIMITE}    90s

Então sou direcionado para a tela de 'terminamos'
    Verificar se elemento está visível    ${ONBOARDING_TERMINAMOS}

Então visualizo os dados de endereço
    Verificar se elemento está visível    ${ONBOARDING_BOLHA_LAYOUT}
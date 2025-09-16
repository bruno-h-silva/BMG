*** Settings ***
Resource    ../resources/base.robot
 
*** Keywords ***

#### DADO 
Dado que clico no botão no botão “Ok, estou pronto“
    [Arguments]    ${nome}    ${mensagem_escreva_aqui_sua_msg}
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E digito um nome                   ${nome}        ${mensagem_escreva_aqui_sua_msg}
    E clico no botão “Ok, estou pronto”

Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording)
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_valido}
    E insiro um token SMS                                                                ${onboarding.token_valido}
    Então devo ser redirecionado para a tela de Boas vindas da Duda

Dado que informe um cpf aleatório
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    Dado que clico em abra sua conta
    preenche cadastro cpf        ${CPF_ALEATORIO}

Dado que clico em abra sua conta 
    Abrir a tela de login
    clicar no botao                        ${ONBOARDING_BTN_ABRA_SUA_CONTA}

Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado
    [Arguments]    ${cpf}
    Dado que clico em abra sua conta
    preenche cadastro cpf    ${cpf}
    Clicar no botao    ${ONBOARDING_BTN_CONTINUAR}
    Inserir token SMS

Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado, sem token
    [Arguments]    ${cpf}
    Dado que clico em abra sua conta
    preenche cadastro cpf    ${cpf}

Dado que estou realizando o pré-cadastro do onboarding e respondi não para PPE
    [Arguments]    ${cpf}
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado   ${cpf}

Dado que solicito o envio um código de confirmação para o email    
    [Arguments]    ${cpf}     ${email}
    Dado que clico em abra sua conta
    preenche cadastro cpf                    ${cpf}
    preencher cadastro E-mail                ${email}

Dado que solicito o envio um código de confirmação para o email com cpf aleatório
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

Dado que estou na tela Digite seu Celular
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}

Dado que envio o documento com foto e selfie
    Dado que clico no botão no botão “Ok, estou pronto“     ${onboarding.nome}    ${onboarding.mensagem.escreva_aqui_sua_msg}
    Clicar no botao    ${ONBOARDING_BTN_COMECAR}
    Aceitar alertas se visivel na tela    Allow    OK
    Clicar no botao    ${ONBOARDING_BTN_TIRAR_FOTO}
    Clicar no botao    ${ONBOARDING_SIM_ENVIAR}
    Clicar no botao    ${ONBOARDING_OK_ESTOU_PRONTO}

Dado que estou no “Chat da Duda” no fluxo de endereço, na pergunta “Para continuar, fala para mim o CEP de onde você mora….”
    Dado que envio o documento com foto e selfie
    E seleciono um cartão
    Verificar se o texto está visível    ${onboarding.mensagem.mensagem_CEP}

Dado que estou no fluxo de Endereço do Onboarding 
    Dado que estou no “Chat da Duda” no fluxo de endereço, na pergunta “Para continuar, fala para mim o CEP de onde você mora….”
    Quando informo o CEP válido
    E informar o nome do meu “bairro” e “logradouro” (CEPs únicos não são preenchidos automaticamente o bairro e rua)
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço

Dado que estou no fluxo de “Dados de renda”
    Dado que estou no “Chat da Duda” no fluxo de endereço, na pergunta “Para continuar, fala para mim o CEP de onde você mora….”
    Quando informo o CEP válido
    E informar o nome do meu “bairro” e “logradouro” (CEPs únicos não são preenchidos automaticamente o bairro e rua)
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço
    Clicar no botao                        ${ONBOARDING_BTN_TUDO_CERTO} 
    Enviar mensagem na Duda                ${onboarding.nome_da_mae}
    Enviar mensagem na Duda                ${onboarding.nome_completo}
    Enviar mensagem na Duda                ${onboarding.data_nascimento}
    Verificar se o texto está visível      ${onboarding.mensagem.renda_mensal}

Dado que estou no fluxo de “PPE”
    Dado que estou no fluxo de “Dados de renda”
    Quando informo o valor mensal da renda
    Então devo informar minha Naturalidade e local de Nascimento
    Verificar se o texto está visível    ${onboarding.mensagem.fluxo_ppe}

Dado que informo o cpf para reinicio de cadastro corretamente 
    ${CPF_ALEATORIO}    FakerLibrary.CPF
    Dado que clico em abra sua conta
    Set Global Variable    ${CPF_ALEATORIO}
    preenche cadastro cpf                    ${CPF_ALEATORIO}
    preencher cadastro E-mail                ${onboarding.email}

Dado que estou no fluxo de “Plano de benefícios”
    Dado que estou no fluxo de “Termo de Adesão”
    Quando estiver na tela de Termo de Adesão

#### QUANDO
Quando clico em "Alterar e-mail"
    alterar email 

Quando faço o fluxo de “Onde você estava”
    Wait Until Page Contains    ${onboarding.mensagem.onde_voce_estava}    ${TIMEOUT}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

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

Quando insiro um celular inválido para validar um código de confirmação
    Verificar se elemento está visível   ${ONBOARDING_INPUT_CELULAR}
    Inserir texto                        ${ONBOARDING_INPUT_CELULAR}    ${onboarding.celular_invalido}
    Clicar no botao                      ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
    Clicar no botao                      ${ONBOARDING_BTN_CONTINUAR}

Quando um modal de dicas é apresentado na tela
    Verificar se elemento está visível    ${ONBOARDING_TXT_MODAL_DICAS}

Quando informo o CEP válido
    Enviar mensagem na Duda    ${onboarding.cep_unico}
    Clicar no botao            ${ONBOARDING_BTN_SIM}

Quando informo o CEP invalido
    Sleep    2s
    Clicar no botao            ${ONBOARDING_BTN_CONTINUAR} 
    Swipe up            
    Enviar mensagem na Duda    ${onboarding.cep_invalido}

Quando informo o CEP válido NAO único
    Enviar mensagem na Duda    ${onboarding.cep_nao_unico}
    Clicar no botao            ${ONBOARDING_BTN_SIM}
    Clicar no botao            ${ONBOARDING_BTN_SIM}
    Enviar mensagem na Duda    ${onboarding.cep_unico_numero}
    Clicar no botao            ${ONBOARDING_BTN_NAO}

Quando estiver na tela de revisão do Endereço
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço

Quando informo o valor mensal da renda
    Enviar mensagem na Duda    ${onboarding.valor_renda}

Quando informo que sou uma pessoa politicamente exposta
    Clicar no botao            ${ONBOARDING_BTN_SIM}

Quando reinicio o cadastro
    Sleep    5
    Terminate Application    ${BUNDLE_ID}
    Activate Application     ${BUNDLE_ID}
    Dado que clico em abra sua conta
    preenche cadastro cpf        ${CPF_ALEATORIO}
    Clicar no botao      ${ONBOARDING_BTN_REINCIAR_CAD}
    Clicar no botao      ${ONBOARDING_BTN_ACEITAR_R_CAD}
    Inserir texto        ${ONBOARDING_INPUT_R_CAD_EMAIL}    ${onboarding.email} 
    Clicar no botao      ${ONBOARDING_BTN_CONTINUAR_REINICIAR}
    Inserir texto        ${ONBOARDING_INPUT_R_CAD_EMAIL}   ${onboarding.celular_primeiros_digitos}
    Clicar no botao      ${ONBOARDING_BTN_CONTINUAR_REINICIAR}

Quando escolho um dos cartões disponíveis
    E seleciono um cartão

Quando crio uma senha válida
    Clicar no botao            ${ONBOARDING_BNT_ACEITO_OS_TERMOS}
    Clicar no botao            ${ONBOARDING_BNT_ESTOU_PRONTO}
    Clicar no botao            ${ONBOARDING_BTN_OK_ENTENDI} 
    Inserir senha eletrônica
    Inserir senha eletrônica

Quando seleciono "Email" na tela de identificação
    clicar no botao                      ${ONBOARDING_BTN_EMAIL_TELA_IDENTIFICACAO} 
    clicar no botao                      ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}
    
Quando insiro um cpf de cadastro reprovado
    [Arguments]  ${cpf}
    preenche cadastro cpf             ${cpf}

### E

E clico em “OK”
    Então deverá ser exibido um modal informando que o “Token inserido incorreto! “
    E clico em “OK, Entendi”

E clico em “OK, Entendi”
    clicar no botao                      ${ONBOARDING_BTN_OK_TOKEN}

E clico no botão “Banco Central do Brasil”
    clicar no botao                      ${ONBOARDING_BTN_BANCO_CENTRAL}

E clico em “?”
    clicar no botao                      ${ONBOARDING_BTN_?}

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
E clico em politica de privacidade para aceitar os termos
    aceitar termos de privacidade

E clico em politica de privacidade e nao aceito os termos
    nao aceitar termos de privacidade
    
E clico em Ok, vou corrigir
    clicar no botao                    ${ONBOARDING_BTN_FECHAR}

E o campo de texto aberto para digitação (“Escreva aqui sua mensagem”)
    [Arguments]    ${text}
    Verificar se o texto está visível    ${text}
    
E clico no botão “Ok, estou pronto”
    clicar no botao    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}

 E os dois botões “Começar” e o “X” (fechar)
     Verificar se elemento está visível    ${ONBOARDING_BTN_FECHAR}
     Verificar se elemento está visível    ${ONBOARDING_BTN_COMECAR}

E é exibido um modal com o texto “Você já é um Cliente 🙂”
    [Arguments]    ${mensagem}
    validar modal    ${ONBOARDING_TXT_JA_E_CLIENTE_BMG}    ${mensagem}

E clico no botão “Voltar”
    clicar no botao    ${ONBOARDING_BTN_VOLTAR}    

E continuo cadastro ate ponto de documento
    [Arguments]    ${nome}    ${mensagem_escreva_aqui_sua_msg}
    E digito um nome               ${nome}        ${mensagem_escreva_aqui_sua_msg}
    E clico no botão “Ok, estou pronto”

E aparece mensagem seu nome é
    [Arguments]    ${mensagem}
    Validar mensagem    ${mensagem}

E clico em alterar o celular
    clicar no elemento se presente na tela     ${ONBOARDING_BTN_OK}  
    clicar no botao                            ${ONBOARDING_BTN_ALTERAR_CELULAR}

E insiro um celular para validar um código de confirmação
    [Arguments]    ${cel}
    Verificar se elemento está visível   ${ONBOARDING_INPUT_CELULAR}
    Input Text                           ${ONBOARDING_INPUT_CELULAR}    ${cel}
    clicar no botao                      ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
    Clicar no botao                      ${ONBOARDING_BTN_OK}
    clicar no botao                      ${ONBOARDING_BTN_CONTINUAR}

E clico no botão “Acessar minha conta”
    clicar no botao    ${ONBOARDING_BTN_ACESSAR_CONTA}

E seleciono um cartão
    Wait Until Element Is Visible    ${ONBOARDING_VAMOS_LA}    ${TIMEOUT_120}
    clicar no botao                  ${ONBOARDING_VAMOS_LA}
    Clicar no botao                  ${ONBOARDING_SELECT_CARTAO_DIGITAL}
    Swipe para encontrar elemento    50    70    50    20    500    ${ONBOARDING_BTN_QUERO_ESTE_CARTAO}
    Clicar no botao                  ${ONBOARDING_BTN_OK_ENTENDI}

E informar o nome do meu “bairro” e “logradouro” (CEPs únicos não são preenchidos automaticamente o bairro e rua)
    Enviar mensagem na Duda    ${onboarding.cep_unico_bairro}
    Enviar mensagem na Duda    ${onboarding.cep_unico_logradouro}
    Clicar no botao            ${ONBOARDING_BTN_SIM}
    Enviar mensagem na Duda    ${onboarding.cep_unico_numero}
    Clicar no botao            ${ONBOARDING_BTN_NAO}

E clico na opção “Ler regulamento”
    Swipe Up to element    ${ONBOARDING_BTN_LER_REGULAMENTO}  
    Clicar no botao        ${ONBOARDING_BTN_LER_REGULAMENTO}  

E clico no botão “Estou pronto”
    Clicar no botao    ${ONBOARDING_BTN_ESTOU_PRONTO}    

E clico no botão "Ok, entendi"
    Clicar no botao    ${ONBOARDING_BTN_OK_ENTENDI}

E preencho o código recebido por email
    Inserir token SMS

E o botão "Continuar" deve estar habilitado
    Element Should Be Enabled    ${ONBOARDING_BTN_CONTINUAR_CAD}
    
 #### ENTÃO
Então botao continuar fica desabilitado
    Wait Until Element Is Visible    ${ONBOARDING_BTN_CONTINUAR}

Então devo ser redirecionado para a tela de Boas vindas da Duda
   # Clicar no elemento                    ${ONBOARDING_AUDIO_ATIVO} 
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
    IF    '${PLATFORM}' == 'bs'
        Element Should Contain Text           ${URL_BANCO_CENTRAL_BRASIL}    ${url.url_banco_central_bs}
    ELSE
        Element Should Contain Text           ${URL_BANCO_CENTRAL_BRASIL}    ${url.url_banco_central}
    END

Entao deverá ser exibido um modal contendo algumas informações sobre o reenvio do código.
    [Arguments]    ${reenviar_codigo}
    Verificar se elemento está visível     ${ONBOARDING_TXT_REENVIO_CODIGO}
    Element Text Should Be                 ${ONBOARDING_TXT_REENVIO_CODIGO}    ${reenviar_codigo}

Então devo visualizar um modal informando que o serviço tá indisponível no momento
    Verificar se elemento está visível    ${ONBOARDING_TXT_INVALIDO}
    
Então deverá ser exibida a tela de Política de Privacidade e Uso do Banco BMG
    Verificar se elemento está visível   ${ONBOARDING_BTN_CONTINUAR_PRIVACID}

Então deverá ser exibida a mensagem de email inválido
    [Arguments]    ${mensagem}
    Verificar se o texto está visível      ${mensagem}  

Então visualizo a mensagem
    [Arguments]    ${mensagem}
    Swipe para validar o texto na tela    50    70    50    30    500    ${mensagem}
    Wait Until Page Contains    ${mensagem}    ${TIMEOUT}
    
Então é exibida um modal com o texto “Você já é um Cliente :)” – com os botões “Acessar minha conta” e “Voltar”
    [Arguments]    ${mensagem}
    validar modal    ${ONBOARDING_TXT_JA_E_CLIENTE}       ${mensagem}

Então é exibida uma Tela “Identificação” – Com o Telefone Celular ou E-mail para selecionar e os botões “Reiniciar Cadastro” e “Continuar”
    [Arguments]   ${telefone}    ${email}
    validar elemento e texto    ${ONBOARDING_BTN_CONTINUAR}    ${telefone}    ${email}
    
Então eu valido os textos exibidos no modal
    [Arguments]    ${documento}    ${local}    ${dedo}    ${validade}   ${ordem}
    validar textos exibidos no modal    ${documento}    ${local}    ${dedo}    ${validade}   ${ordem}

Então visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?
    [Arguments]    ${mensagem}
    como gostaria de ser chamado        ${mensagem}

Então sou direcionado para a tela de digitação de senha eletrônica
    Verificar se elemento está visível   ${LOGIN_TXT_SENHA_ELETR}

Então o chat é exibido do mesmo ponto que parei envio de documento
    Swipe Up to element    ${ONBOARDING_TXT_VOCE_PAROU_ENVIAR_DOC}
    Verificar se elemento está visível   ${ONBOARDING_TXT_VOCE_PAROU_ENVIAR_DOC}
    Swipe Up to element    ${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}
    Verificar se elemento está visível   ${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}

Então o chat é exibido do mesmo ponto que parei como ser chamado
    Swipe Up to element    ${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}
    Verificar se elemento está visível    ${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}
    Swipe Up to element    ${ONBOARDING_TXT_VOCE_PAROU_COMO_SER_CHAMADO}
    Verificar se elemento está visível    ${ONBOARDING_TXT_VOCE_PAROU_COMO_SER_CHAMADO}

Então devo visualizar um modal informando que não é possível prosseguir
    Verificar se elemento está visível    ${ONBOARDING_TXT_NAO_E_POSSIVEL_SEGUIR}

Então sou direcionado para a pergunta relacionado ao fluxo de “Estado em que foi emitido o documento”
    Wait Until Page Contains    ${onboarding.mensagem.saber_estado_documento}

Então sou direcionado para a pergunta relacionado ao fluxo de “Endereço”
    Wait Until Page Contains    ${onboarding.mensagem.fluxo_endereco}

Então sou direcionado para a pergunta relacionado ao fluxo de “Qual a sua renda”
    Wait Until Page Contains    ${onboarding.mensagem.qual_sua_renda}

Então sou direcionado para a pergunta relacionado ao fluxo de “Pessoa Politicamente Exposta”
    Wait Until Page Contains    ${onboarding.mensagem.politicamente_exposta}

Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço
    Verificar se elemento está visível    ${ONBOARDING_MODAL_MEU_ENDERECO}

Então sou direcionado para a pergunta relacionado ao fluxo de “Conhecer planos”
    Wait Until Page Contains    ${onboarding.mensagem.plano_beneficios}

Então sou direcionado para a pergunta relacionado ao fluxo
    [Arguments]    ${mensagem}
    Verificar se o texto está visível      ${mensagem} 

Então devo conseguir editar os campos já preenchidos.
    ${elemento}    ELEMENT_BY_TEXT    Meu endereço
    E clico no botao com o texto "cep"
    E clico no botao com o texto "cancelar"
    Procurar elemento na tela    ${elemento}
    E clico no botao com o texto "número"
    Swipe rigth to left    xpath=(//XCUIElementTypeCollectionView)[last()]
    E clico no botao com o texto "cancelar"
    Procurar elemento na tela    ${elemento}
    E clico no botao com o texto "complemento"
    Swipe rigth to left    xpath=(//XCUIElementTypeCollectionView)[last()]
    E clico no botao com o texto "cancelar"
    Procurar elemento na tela    ${elemento}
    E clico no botao com o texto "bairro"
    E clico no botao com o texto "cancelar"

Então devo conseguir editar os campos já preenchidos
    ${elemento}    ELEMENT_BY_TEXT    Meus dados pessoais
    E clico no botao com o texto "data_de_nascimento"
    E clico no botao com o texto "cancelar"
    Procurar elemento na tela    ${elemento}
    E clico no botao com o texto "nome_completo"
    E clico no botao com o texto "cancelar"
    Procurar elemento na tela    ${elemento}
    E clico no botao com o texto "nome_da_mãe"
    E clico no botao com o texto "cancelar"
    Procurar elemento na tela    ${elemento}
    E clico no botao com o texto "cnh"
    E clico no botao com o texto "cancelar"
    

Então devo informar minha Naturalidade e local de Nascimento
    Clicar no botao    ${ONBOARDING_BTN_ESCOLHA_UMA_OPCAO}
    Clicar no botao    ${ONBOARDING_BTN_ASSALARIADO}
    Clicar no botao    ${ONBOARDING_BTN_SIM}
    Clicar no botao    ${ONBOARDING_BTN_ESCOLHA_UMA_OPCAO}
    Clicar no botao    ${ONBOARDING_SELECT_ALAGOAS}
    Clicar no botao    ${ONBOARDING_BTN_ESCOLHA_UMA_OPCAO}
    Clicar no botao    ${ONBOARDING_SELECT_ALAZAO}

Então devo seguir para o fluxo de enviar dados pessoais
    Verificar se o texto está visível    ${onboarding.mensagem.relacao_ppe}
    
Dado que estou no fluxo de “Termo de Adesão”
    Dado que estou no fluxo de “Dados de renda”
    Quando informo o valor mensal da renda
    Então devo informar minha Naturalidade e local de Nascimento
    Verificar se o texto está visível    ${onboarding.mensagem.fluxo_ppe}
    Clicar no botao                      ${ONBOARDING_BTN_NAO}
    Digitar na Duda                      ${onboarding.numero_habilitacao}
    Clicar no botao                      ${ONBOARDING_BTN_ESCOLHA_UMA_OPCAO}
    Clicar no botao                      ${ONBOARDING_SELECT_CBMERJ}
    Digitar na Duda                      ${onboarding.data_habilitacao}    
    Clicar no botao                      ${ONBOARDING_BTN_ESCOLHA_UMA_OPCAO}
    Sleep    5
    Clicar no botao                      ${ONBOARDING_SELECT_AMAZONAS}
    Clicar no botao                      ${ONBOARDING_BTN_OK_ENTENDI_FLUXO_TERMOS} 
    Swipe Up
    Clicar no botao                      ${ONBOARDING_BTN_TUDO_CERTO}
    Swipe Up

Quando estiver na tela de Termo de Adesão
    Verificar se o texto está visível    ${onboarding.mensagem.exibicao_dos_termos}
    Clicar no botao    ${ONBOARDING_BTN_OK_VOU_LER}
    Clicar no botao    ${ONBOARDING_BTN_LI_CONCORDO}
    Swipe Up

Então devo abrir os termos de adesão e avaliar se está tudo certo
    Swipe Up to element                  ${ONBOARDING_BTN_VISUALIZAR_TERMO} 
    Clicar no botao                      ${ONBOARDING_BTN_VISUALIZAR_TERMO} 
    Verificar se o texto está visível    ${onboarding.mensagem.termo_comunicacao}

Então exibe o Regulamento do Programa de Benefícios para o usuário
    Verificar se elemento está visível    ${ONBOARDING_TXT_REGULAMENTO_DO_PLANO}

Então sou direcionado para a tela “Terminamos, [nome]”
    Verificar se o texto está visível    ${onboarding.mensagem.fluxo_senha_terminamos}

Então deverá ser exibida uma mensagem de cpf inválido
    Wait Until Element Is Visible    ${ONBOARDING_TXT_CPF_INVALIDO}
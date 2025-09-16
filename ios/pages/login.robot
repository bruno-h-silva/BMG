*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${POPUP_BTN_FECHAR}                            id=btn_fechar
${LOGIN_BTN_ENTRAR}                            xpath=//*[@name="btn_entrar" or @name='Entrar']
${BTN_CONTINUAR}                               id=btn_continuar
${HOME_BTN_ENTRAR}                             id=btn_entrar
${HOME_BTN_ABRA_SUA_CONTA}                     id=Abra sua conta
${HOME_BTN_DUVIDAS_DUDA}                       id=${prefixo_${ENV}}/duda_image_view
${HOME_BTN_CODIGO_TOKEN}                       id=${prefixo_${ENV}}/tokenGeneratorButton
${LOGIN_INPUT_CPF}                             id=textfield_cpf
${LOGIN_BTN_CONTINUAR}                         id=Continuar
${LOGIN_BTN_LEMBRAR_CPF}                       id=${prefixo_${ENV}}/lembrar_cpf_switch
${LOGIN_INPUT_SENHA}                           class=XCUIElementTypesSecureTextField
${LOGIN_TXT_SENHA_ELETR}                       id=Senha eletrônica
${LOGIN_BTN_DELETAR}                           id=com.google.android.inputmethod.latin:id/key_pos_number_line4_1    
${LOGIN_BTN_SEGUIR_SENHA}                      id=com.google.android.inputmethod.latin:id/key_pos_ime_action
${LOGIN_BTN_FECHAR_MODAL}                      id=${prefixo_${ENV}}/imageViewAboutTokenFragmentClose
${LOGIN_BTN_AGORA_NAO}                         id=Agora não
${HOME_LOG_TXT_OLA}                            xpath=//XCUIElementTypeOther[contains(@name,'Olá')]
${HOME_BTN_PULAR_DUDA}                         id=Pular
${LOGIN_BTN_VAMOS_COMECAR}                     id=btn_vamos_começar!
${LOGIN_BTN_COMECAR}                           id=Começar
${LOGIN_BTN_ENVIAR_CODIGO}                     id=btn_enviar_código
${LOGIN_BTN_SENHA_CARTAO}                      id=entrar_button
${LOGIN_BTN_INFORMAR_SENHA}                    id=Informar senha
${LOGIN_BTN_ALTERAR_TELEFONE}                  id=Alterar telefone
${LOGIN_INPUT_SMS}                             id=${prefixo_${ENV}}/digito_1  
${TOKEN_INPUT_cvv}                             id=cpf_value_edittext
${TOKEN_INPUT_SENHA_CARTAO}                    xpath=//XCUIElementTypeApplication[@name="Homologação"]/XCUIElementTypeWindow[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[2]/XCUIElementTypeScrollView/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[3]
${TOKEN_BTN_TECLA_1}                           id=1
${TOKEN_BTN_TECLA_2}                           id=2
${TOKEN_BTN_TECLA_3}                           id=3
${TOKEN_BTN_TECLA_4}                           id=4
${TOKEN_BTN_TECLA_5}                           id=5
${TOKEN_BTN_TECLA_6}                           id=6
${TOKEN_BTN_TECLA_7}                           id=7
${TOKEN_BTN_TECLA_8}                           id=8    
${TOKEN_BTN_TECLA_9}                           id=9  
${TOKEN_INPUT_SENHA}                           id=${prefixo_${ENV}}/linear_layout
${LOGIN_BTN_FECHAR_MODAL_NPS}                  xpath=//android.widget.Button[@content-desc="Agora não"]
${LOGIN_BTN_FECHAR_MODAL_NPS_X}                id=Fechar
${HOME_VIEW}                                   xpath=//android.view.View/android.widget.ScrollView/android.view.View[1]
${HOME_BTN_PERMITIR_LOCALIZACAO}               xpath=//*[@name="Permitir Durante o Uso do App" or @name="Allow While Using App"]
${TOKEN_MSG_SUCESSO}                           id=Código validado com sucesso
${TOKEN_MSG_SUCESSO_CARTAO}                    id=Cartão validado com sucesso
${TOKEN_BTN_CONTINUAR_SUCESSO}                 id=btn_ativar_token
${TOKEN_BTN_IR_CONTA}                          id=btn_ir_para_minha_conta
${TOKEN_BTN_PERMITIR_POPUP}                    xpath=//*[@name="Permitir" or @name="Allow"]
${FECHAR_TECLADO}                              xpath=//XCUIElementTypeButton[@name="Done"]
${LOGIN_BTN_VALIDAR_SENHA_CARTAO}              id=btn_validar_senha_do_cartão
${LOGIN_BTN_BMG_EMPRESAS}                      id=BMG EMPRESAS

*** Keywords ***
Abrir a tela de login
    Abrir o app apos tela de ajuste

Fazer login
    [Arguments]    ${cpf}      ${senha}
    Clicar no botao                ${LOGIN_BTN_ENTRAR}
    Inserir cpf      ${cpf}
    Inserir senha    ${senha}

Pular token
    Wait Until Element Is Visible    ${POPUP_BTN_FECHAR}    timeout=15s
    Clicar no botao com sleep    ${POPUP_BTN_FECHAR}    2s
 
Seguir para a home
    FOR    ${INDEX}    IN RANGE    1    21
        ${NAO}=        Run Keyword And Return Status    Element Should Be Visible    ${LOGIN_BTN_AGORA_NAO}
        ${NPS}=        Run Keyword And Return Status    Element Should Be Visible    ${LOGIN_BTN_FECHAR_MODAL_NPS_X}
        ${DUDA}=       Run Keyword And Return Status    Element Should Be Visible    ${HOME_BTN_PULAR_DUDA}
        ${HOME}=       Run Keyword And Return Status    Element Should Be Visible    ${HOME_BTN_VER_EXTRATO}
        IF    '${NAO}' == '${true}'
            Click Element    ${LOGIN_BTN_AGORA_NAO}
        ELSE IF    '${NPS}' == '${true}'
            Click Element     ${LOGIN_BTN_FECHAR_MODAL_NPS_X}
        ELSE IF    '${DUDA}' == '${true}'
            Click Element     ${HOME_BTN_PULAR_DUDA}
        ELSE IF    '${HOME}' == '${true}'
            Exit For Loop
        ELSE
            Run Keyword If    ${INDEX}>=20    Fail    Elemento não encontrado: ${HOME_BTN_VER_EXTRATO}
        END
    END

Validar que estou logado
    Verificar se elemento está visível         ${HOME_BTN_VER_EXTRATO}

Inserir cpf
    [Arguments]    ${cpf}
    Verificar se elemento está visível    ${LOGIN_INPUT_CPF}
    Input Text    ${LOGIN_INPUT_CPF}    ${cpf}
    Clicar no botao    ${BTN_CONTINUAR}

Inserir senha
    [Arguments]    ${senha}
    Verificar se elemento está visível     ${LOGIN_INPUT_SENHA}
    Input Text                             ${LOGIN_INPUT_SENHA}     ${senha}

Fazer login e ir para a home
    [Arguments]      ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login     ${cpf}      ${senha} 
    Seguir para a home

 
Inserir token SMS   
    Wait Until Element Is Visible              ${TOKEN_BTN_TECLA_4}             ${TIMEOUT}   
    Repeat Keyword    6   Click Element        ${TOKEN_BTN_TECLA_4}

Inserir token CVV
    [Arguments]    ${cvv}
    Wait Until Element Is Visible              ${TOKEN_INPUT_cvv}               ${TIMEOUT}
    Input Text                                 ${TOKEN_INPUT_cvv}               ${cvv}
    Clicar no botao                            ${LOGIN_BTN_VALIDAR_SENHA_CARTAO}
    Clicar no botao                            ${LOGIN_BTN_INFORMAR_SENHA}
    Verificar se o texto está visível    senha de quatro dígitos
    Inserir senha cartão

Inserir senha eletrônica
    Inserir senha cartão
     clicar no botao                             ${TOKEN_BTN_TECLA_5}
     clicar no botao                             ${TOKEN_BTN_TECLA_7}

Seguir para o token
    Verificar se o texto está visível    Ativar token
    clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR}
    clicar no botao                            ${LOGIN_BTN_ENVIAR_CODIGO}

Seguir para o token cvv
    clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR}
    clicar no botao                            ${LOGIN_BTN_COMECAR}
    
Inserir senha cartão
    Digitar a senha    @{caracteres_senha_cartao}

Validar token login
    Seguir para o token
    Inserir token SMS
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_IR_CONTA}

Validar token login CVV
    [Arguments]    ${cvv}
    Seguir para o token cvv
    Inserir token CVV    ${cvv}
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO_CARTAO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Verificar se o texto está visível    Ir para minha conta
    Clicar no botao    ${TOKEN_BTN_IR_CONTA}

Logar no app validando Token SMS
    [Arguments]            ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    1s
        ${TOKEN}=         Run Keyword And Return Status    Element Should Be Visible    ${LOGIN_BTN_VAMOS_COMECAR}
        IF    '${TOKEN}' == '${true}'
            Validar token login
            Seguir para a home
            Exit For Loop
        ELSE IF  ${INDEX}>=15
            Seguir para a home
            Exit For Loop
        END
    END
    Validar que estou logado

Logar no app validando Token CVV
    [Arguments]   ${cpf}      ${senha}    ${cvv}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    1s
        ${TOKEN}=         Run Keyword And Return Status    Element Should Be Visible    ${LOGIN_BTN_VAMOS_COMECAR}
        IF    '${TOKEN}' == '${true}'
            Validar token login CVV    ${cvv}
            Seguir para a home
            Exit For Loop
        ELSE IF  ${INDEX}>=15
            Seguir para a home
            Exit For Loop
        END
    END
    Validar que estou logado

Logar no app
    [Arguments]            ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Run Keyword And Ignore Error    Pular token
    Seguir para a home
    Validar que estou logado

Selecionar conta PJ
    Clicar no botao    ${LOGIN_BTN_BMG_EMPRESAS}

Logar no app selecionando conta PJ
    [Arguments]            ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Selecionar conta PJ
    Run Keyword And Ignore Error    Pular token
    Seguir para a home
    Validar que estou logado

Abrir o app apos tela de ajuste
    Repeat Keyword    2    Aceitar permissoes de primeira instalacao do app
    Activate Application     ${BUNDLE_ID}
    FOR    ${INDEX}    IN RANGE    1    6
        ${STATUS}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${LOGIN_BTN_ENTRAR}    timeout=7s
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE IF    '${STATUS}' == '${false}'
            Terminate Application    ${BUNDLE_ID}
            Activate Application     ${BUNDLE_ID}
            Repeat Keyword    2    Aceitar permissoes de primeira instalacao do app
            Alterar permissao de localizacao para sempre permitir
            Activate Application     ${BUNDLE_ID}
        ELSE
            Run Keyword If    ${INDEX}>=5    Fail    Nao foi possivel abrir o app
        END
    END

Aceitar permissoes de primeira instalacao do app
    Accept Alerts    Permitir Durante o Uso do App
    Accept Alerts    Allow While Using App
    Accept Alerts    Permitir
    Accept Alerts    Allow
    Accept Alerts    OK

Alterar permissao de localizacao para sempre permitir
    Accept Alerts    Change to Always Allow
    Accept Alerts    Alterar para Sempre Permitir
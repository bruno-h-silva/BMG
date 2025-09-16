*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${POPUP_BTN_FECHAR}                            id=${prefixo_${ENV}}/imageViewBottomSheetPermissionsAppClose
${HOME_BTN_ENTRAR}                             id=${prefixo_${ENV}}/button_fragment_logar_entrar
${HOME_BTN_ABRA_SUA_CONTA}                     id=${prefixo_${ENV}}/button_fragment_logar_abra_sua_conta
${HOME_BTN_DUVIDAS_DUDA}                       id=${prefixo_${ENV}}/duda_image_view
${HOME_BTN_CODIGO_TOKEN}                       id=${prefixo_${ENV}}/tokenGeneratorButton
${LOGIN_INPUT_CPF}                             id=${prefixo_${ENV}}/cpf_value_edittext
${LOGIN_BTN_CONTINUAR}                         id=${prefixo_${ENV}}/continuar_button
${LOGIN_BTN_LEMBRAR_CPF}                       id=${prefixo_${ENV}}/lembrar_cpf_switch
${LOGIN_INPUT_SENHA}                           id=${prefixo_${ENV}}/senha_edit_text
${LOGIN_BTN_DELETAR}                           id=com.google.android.inputmethod.latin:id/key_pos_number_line4_1    
${LOGIN_BTN_SEGUIR_SENHA}                      id=com.google.android.inputmethod.latin:id/key_pos_ime_action
${LOGIN_BTN_FECHAR_MODAL}                      id=${prefixo_${ENV}}/imageViewAboutTokenFragmentClose
${LOGIN_BTN_AGORA_NAO}                         id=${prefixo_${ENV}}/buttonOnboardingProductOfferNotNow
${HOME_LOG_TXT_OLA}                            xpath=//android.view.View[contains(@content-desc,'Olá')]
${HOME_BTN_PULAR_DUDA}                         xpath=//android.widget.Button[@content-desc="Pular"]
${HOME_BTN_MINHA_CONTA}                        xpath=//android.view.View[@content-desc="Conta"]
${LOGIN_BTN_VAMOS_COMECAR}                     id=${prefixo_${ENV}}/buttonAboutTokenFragmentStart
${LOGIN_BTN_ENVIAR_CODIGO}                     id=${prefixo_${ENV}}/buttonBaseSecurityAboutFragmentStart
${LOGIN_BTN_SENHA_CARTAO}                      id=${prefixo_${ENV}}/continueButton    
${LOGIN_BTN_INFORMAR_SENHA}                    id=${prefixo_${ENV}}/buttonBaseSecurityAboutFragmentStart
${LOGIN_BTN_ALTERAR_TELEFONE}                  id=${prefixo_${ENV}}/buttonBaseSecurityAboutFragmentSecondary
${LOGIN_INPUT_SMS1}                            id=${prefixo_${ENV}}/digito_1
${LOGIN_INPUT_SMS2}                            id=${prefixo_${ENV}}/digito_2
${LOGIN_INPUT_SMS3}                            id=${prefixo_${ENV}}/digito_3
${LOGIN_INPUT_SMS4}                            id=${prefixo_${ENV}}/digito_4
${LOGIN_INPUT_SMS5}                            id=${prefixo_${ENV}}/digito_5
${LOGIN_INPUT_SMS6}                            id=${prefixo_${ENV}}/digito_6
${TOKEN_INPUT_cvv}                             xpath=//*[@resource-id='br.com.bancobmg.bancodigital.qa:id/inputTextCvv']
${TOKEN_INPUT_SENHA}                           id=${prefixo_${ENV}}/linear_layout
${TOKEN_DIGITAR_SENHA_CARTAO}                  id=br.com.bancobmg.bancodigital.qa:id/senha_edit_text
${LOGIN_BTN_FECHAR_MODAL_NPS}                  xpath=//android.widget.Button[@content-desc="Fechar"]
${HOME_VIEW}                                   xpath=//android.view.View/android.widget.ScrollView/android.view.View[1]
${TOKEN_MSG_SUCESSO}                           xpath=//android.widget.TextView[@resource-id='${prefixo_qa}/textViewSuccessStepValidationTitle']
${TOKEN_BTN_CONTINUAR_SUCESSO}                 xpath=//android.widget.Button[@text='Continuar']
${TOKEN_TXT_TOKEN_ATIVO}                       xpath=//android.widget.TextView[@text='Pronto, seu token está ativo!']
${TOKEN_LABEL_SENHA}                           id=${prefixo_${ENV}}/dashed_edittext
${HOME_SALDO_CONTA}                            xpath=//android.view.View[@content-desc="Saldo da conta"]
${BTN_MINHA_CONTA}                             xpath=//android.view.View[@content-desc="Minha Conta"]
${ESCOLHER_CONTA_CNPJ_CT_166_PIX}              xpath=//android.widget.TextView[@text='ag: **89 c/c: ***47-9']
${SEGURANÇA_ESQUECI_SENHA}                     id=${prefixo_${ENV}}/esqueci_minha_senha_button

*** Keywords ***
Abrir a tela de login
    FOR    ${INDEX}    IN RANGE    1    21
        ${FECHAR}=    Run Keyword And Return Status    Element Should Be Visible    ${POPUP_BTN_FECHAR}
        ${ENTRAR}=    Run Keyword And Return Status    Element Should Be Visible    ${HOME_BTN_ENTRAR}
        IF    '${FECHAR}' == '${true}'
            Click Element     ${POPUP_BTN_FECHAR}
            Exit For Loop
        ELSE IF    '${ENTRAR}' == '${true}'
            Exit For Loop
        ELSE
            Run Keyword If    ${INDEX}>=20    Fail    Elemento Não encontrado.
        END
    END

Fazer login
    [Arguments]         ${cpf}      ${senha}
    Clicar no botao     ${HOME_BTN_ENTRAR}
    Inserir cpf         ${cpf}
    Inserir senha       ${senha}

Logar no app com cartão ativo
    [Arguments]    ${cpf}      ${senha}    ${cvv}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Seguir para o token
    pix.Inserir token CVV      ${cvv}
    Inserir senha cartão login

Inserir senha cartão login
    Press Keycode    49
    Press Keycode    53
    Press Keycode    57
    Press Keycode    51
    Sleep    5s
    Verificar se elemento está visível com tempo de espera    ${LOGIN_BTN_SENHA_CARTAO}         60s
    Clicar no botao         ${LOGIN_BTN_SENHA_CARTAO}
    Pular duda

Seguir para esqueci a senha
    [Arguments]         ${cpf}      ${senha}
    Abrir a tela de login
    Clicar no botao     ${HOME_BTN_ENTRAR}
    Inserir cpf         ${cpf}
    Clicar no botao     ${SEGURANÇA_ESQUECI_SENHA} 
    
Seguir para a home
    clicar no botao              ${LOGIN_BTN_FECHAR_MODAL}
    Pular duda

Seguir para a home sem duda
    clicar no botao              ${LOGIN_BTN_FECHAR_MODAL}

Seguir para minha conta
    clicar no botao              ${LOGIN_BTN_FECHAR_MODAL}
    Clicar no botao              ${BTN_MINHA_CONTA}
    Fechar modal NPS

Pular duda
    clicar no botao              ${LOGIN_BTN_AGORA_NAO}
    Fechar modal NPS

Validar que estou logado
    sleep    3
    Verificar se elemento está visível         ${HOME_LOG_TXT_OLA}
 
Inserir cpf
    [Arguments]    ${cpf}
    Verificar se elemento está visível         ${LOGIN_INPUT_CPF}
    Input Text                                 ${LOGIN_INPUT_CPF}    	    ${cpf}     
    Clicar no botao                            ${LOGIN_BTN_CONTINUAR}

Inserir senha
    [Arguments]    ${senha}
    Verificar se elemento está visível         ${LOGIN_INPUT_SENHA}
    Input Text                                 ${LOGIN_INPUT_SENHA}         ${senha}

Logar no app validando Token SMS/CARTAO
    [Arguments]            ${cpf}      ${senha}    ${cvv}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Seguir para o token
    FOR    ${INDEX}    IN RANGE    1    21
        Sleep    2s
        ${SMS}=       Run Keyword And Return Status    Element Should Be Visible    ${TOKEN_LABEL_SENHA}
        ${CARTAO}=    Run Keyword And Return Status    Element Should Be Visible    ${TOKEN_INPUT_cvv}
        IF         '${SMS}' == '${true}'
            Inserir token SMS    4
            Exit For Loop
        ELSE IF    '${CARTAO}' == '${true}'
            Inserir token CVV    ${cvv}
            Exit For Loop
        ELSE
            Run Keyword If    ${INDEX}>=20    Fail    Elemento Não encontrado.
        END
    END
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    # Verificar se elemento está visível    ${TOKEN_TXT_TOKEN_ATIVO}
    # Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Pular duda
    Validar que estou logado
 
 
Logar no app validando Token CVV
    [Arguments]            ${cpf}      ${senha}    ${cvv}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Seguir para o token
    Inserir token CVV    ${cvv}
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    # Verificar se elemento está visível    ${TOKEN_TXT_TOKEN_ATIVO}
    # Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Pular duda
    Validar que estou logado

Sair do app e entrar com outra conta
    [Arguments]    ${cpf}    ${senha}
    Clicar no botao      ${HOME_BTN_MENU}
    Swipe para validar elemento   30    70    30    20    2000    ${HOME_BTN_SAIR_DO_APP}
    Clicar no botao      ${HOME_BTN_SAIR_DO_APP}
    Fazer login    ${cpf}    ${senha}
    Clicar no botao      ${LOGIN_BTN_FECHAR_MODAL}

Logando no app validando Token CVV
    [Arguments]            ${cpf}      ${senha}    ${cvv}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Seguir para o token
    Inserir token CVV    ${cvv}
    Sleep    1
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    # Verificar se elemento está visível    ${TOKEN_TXT_TOKEN_ATIVO}
    # Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Pular duda
    Validar que estou logado
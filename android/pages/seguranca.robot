*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${SEGURANÇA_VAMOS_COMEÇAR}                      id=${prefixo_${ENV}}/buttonAboutTokenFragmentStart   
${SEGURANÇA_COMEÇAR}                            id=${prefixo_${ENV}}/buttonBaseSecurityAboutFragmentStart                    
${HOME_BTN_ABRA_SUA_CONTA}                      id=${prefixo_${ENV}}/button_fragment_logar_abra_sua_conta
${HOME_BTN_CONTINUAR}                           id=${prefixo_${ENV}}/continuar_button
${HOME_BTN_ACESSAR_MINHA_CONTA}                 id=${prefixo_${ENV}}/btnAcessar
${HOME_TXT_VOCE_JA_E_CLIENTE}                   xpath=//android.widget.TextView[@text='Você já é um cliente :)']
${HOME_TXT_CPF_INVALIDO}                        xpath=//android.widget.TextView[@text='CPF Inválido']
${HOME_TXT_CARTAO_VALIDADO}                     xpath=//android.widget.TextView[@text='Cartão validado com sucesso!']
${HOME_TXT_CRIAR_SENHA_ELETRONICA}              xpath=//android.widget.TextView[@text='Criar senha eletrônica']
${HOME_BTN_CONTINUAR_VALIDACAO_CVV}	            id=${prefixo_${ENV}}/continueButton
${HOME_BTN_ESQUECI_MINHA_SENHA}                 id=${prefixo_${ENV}}/esqueci_minha_senha_button
${BTN_CONTINUAR_CVV}                            id=${prefixo_${ENV}}/buttonFragmentValidateCvvContinue
${INSERIR_SENHA_QUATRO_DIGITOS}                 xpath=/hierarchy/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.FrameLayout/android.view.ViewGroup/android.widget.ScrollView/android.view.ViewGroup/android.view.ViewGroup/android.view.ViewGroup/android.view.ViewGroup/android.widget.LinearLayout[2]/android.widget.LinearLayout/android.widget.LinearLayout[1]/android.view.ViewGroup/android.view.View
${CHECK_BOX_TERMOS_USO_IMAGEM}                  id=${prefixo_${ENV}}/check_accept_image_terms
${SEGURANCA_BTN_CONTINUAR_TOKEN}                id=${prefixo_${ENV}}/buttonFragmentValidateCodeTokenContinue
${SEGURANCA_CAMPO_DIGITAR_SENHA}                xpath=//android.widget.LinearLayout[@text=''][2]
${SEGURANCA_BTN_CONTINUAR_ESQUECI_SENHA}        id=${prefixo_${ENV}}/buttonForgotMyPasswordContinue
${SEGURANCA_TXT_ERRO_SENHA}                     xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/textViewSuccessChangePasswordTitle"]
${SEGURANCA_TXT_CVV_VALIDADO_SUCESSO}           xpath=//android.widget.TextView[@text='CVV validado com sucesso!']
${SEGURANCA_TXT_ERRO_TRANSFERENCIA}             xpath=//android.widget.TextView[@text='Ops, algo deu errado']
${SEGURANCA_TXT_AGENDAMENTO_SUCESSO}            xpath=//android.widget.TextView[@text='Agendamento realizado com sucesso.']
${SEGURANCA_TXT_TRANSF_REALI_SUCESSO}           xpath=//android.widget.TextView[@text='Transferência realizada com sucesso']
${SEGURANCA_TXT_SELF_VALILDADA}                 xpath=//android.widget.TextView[@text='Selfie validada com sucesso!']
${SEGURANCA_TXT_SEIS_NUMEROS}                   xpath=//android.widget.TextView[@text='Deve conter seis números']
${BTN_CONTINUAR_VALIDACAO_CVV}	                xpath=//android.widget.Button[@text='Validar senha do cartão']
${SEGURANÇA_CAMPO_DIGITO_SENHA}                 xpath=//android.widget.LinearLayout[@resource-id="br.com.bancobmg.bancodigital.qa:id/linear_layout"]/android.widget.LinearLayout[1]/android.view.ViewGroup
${SEGURANCA_TXT_SENHA}                          xpath=//android.widget.LinearLayout[@resource-id="br.com.bancobmg.bancodigital.qa:id/linear_layout"]/android.widget.LinearLayout[1]
${SEGURANCA_BTN_1}                              xpath=(//android.widget.TextView[@resource-id="com.google.android.inputmethod.latin:id/0_resource_name_obfuscated"])[1]
${SEGURANCA_BTN_5}                              xpath=(//android.widget.TextView[@resource-id="com.google.android.inputmethod.latin:id/0_resource_name_obfuscated"])[9]
${SEGURANCA_BTN_9}                              xpath=(//android.widget.TextView[@resource-id="com.google.android.inputmethod.latin:id/0_resource_name_obfuscated"])[17]
${SEGURANCA_BTN_3}                              xpath=(//android.widget.TextView[@resource-id="com.google.android.inputmethod.latin:id/0_resource_name_obfuscated"])[5]
${PAGAR_BTN_TRANSFERIR_DINHEIRO}                xpath=//android.widget.Button[@content-desc="Transferir dinheiro"]
${PAGAR_BTN_OUTRA_CONTA}                        id=${prefixo_${ENV}}/outra_conta_button
${PAGAR_SELECIONAR_BANCO}                       id=${prefixo_${ENV}}/banco_text_input_edit_text
${PAGAR_BANCO_SELECIONADO}                      xpath=//android.view.ViewGroup[@content-desc="1 - Banco do Brasil S.A."]
${PAGAR_INPUT_PESQ_BANCO}                       id=${prefixo_${ENV}}/search_edit_text
${PAGAR_SELEC_BANCO_BMG}                        xpath=//android.view.ViewGroup[@content-desc="318 - Banco BMG S.A."]
${PAGAR_INPUT_AGENCIA}                          id=${prefixo_${ENV}}/agencia_text_input_edit_text
${PAGAR_INPUT_CONTA}                            id=${prefixo_${ENV}}/conta_text_input_edit_text
${PAGAR_INPUT_DIGITO}                           id=${prefixo_${ENV}}/digito_text_input_edit_text
${PAGAR_TITULARIDADE}                           id=${prefixo_${ENV}}/titularidade_text_input_edit_text
${PAGAR_MESMA_TITULARIDADE}                     xpath=//android.view.ViewGroup[@content-desc="Mesma titularidade"]
${PAGAR_BTN_CONTINUAR}                          id=${prefixo_${ENV}}/continuar_button
${PAGAR_CONTINUAR_VIA_TRANSFERENCIA}            xpath=//android.widget.TextView[@text='Continuar via Transferência']
${PAGAR_INPUT_VALOR}                            id=${prefixo_${ENV}}/valor_aplicar_inputedittext
${PAGAR_CONFIRMAR_TRANSFERENCIA}                id=${prefixo_${ENV}}/confirmar_transferencia_button
${PAGAR_CEP_ENDERECO}                           id=${prefixo_${ENV}}/terceiroFatorTextInputEditText
${PAGAR_BTN_ENVIAR}                             id=${prefixo_${ENV}}/sendButton
${PAGAR_EMAIL_ATUAL}                            id=${prefixo_${ENV}}/terceiroFatorTextInputEditText
${PAGAR_AGENDAR}                                id=${prefixo_${ENV}}/agendar_button
${PAGAMENTOS_TXT_CONFIRME_DADOS}                xpath=//android.widget.TextView[@text="Confirme os dados abaixo:"]
${SEGURANCA_INPUT_RESPOSTA_3FATOR}              id=${prefixo_${ENV}}/terceiroFatorTextInputEditText
${SEGURANCA_CEP_3FATOR}                         xpath=//android.widget.TextView[@text="Qual é o CEP do seu endereço?"]
${SEGURANCA_NOME_MAE_3FATOR}                    xpath=//android.widget.TextView[@text="Qual é o primeiro nome da sua mãe?"]
${SEGURANCA_EMAIL_3FATOR}                       xpath=//android.widget.TextView[@text="Qual é o seu e-mail atual?"]

*** Keywords ***
token SMS esqueci a senha
    Inserir token SMS                    4
    Clicar no botao                      ${SEGURANCA_BTN_CONTINUAR_TOKEN} 
    Clicar no botao                      ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}

digitar senha nova senha incorreta
    Clicar no botao    ${SEGURANCA_CAMPO_DIGITAR_SENHA} 
    Press Keycode    8 
    Press Keycode    12  
    Press Keycode    16
    Press Keycode    10  
    Press Keycode    12  
    Press Keycode    14
    Press Keycode    66   
    Clicar no botao    ${SEGURANCA_BTN_CONTINUAR_ESQUECI_SENHA}

Inserir CEP 3º fator
    Inserir texto      ${SEGURANCA_INPUT_RESPOSTA_3FATOR}    ${seguranca.cep_3fator}
    Clicar no botao    ${PAGAR_BTN_ENVIAR}

Inserir nome da mãe 3º fator
    Inserir texto      ${SEGURANCA_INPUT_RESPOSTA_3FATOR}    ${seguranca.nome_mae_3fator}
    Clicar no botao    ${PAGAR_BTN_ENVIAR}

Inserir e-mail 3º fator
    Inserir texto      ${SEGURANCA_INPUT_RESPOSTA_3FATOR}    ${seguranca.email_3fator}
    Clicar no botao    ${PAGAR_BTN_ENVIAR}

Validar 3º fator com sucesso
    FOR    ${INDEX}    IN RANGE    1    11
        Sleep    1s
        ${CEP}=        Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_CEP_3FATOR}
        ${MAE}=        Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_NOME_MAE_3FATOR}
        ${EMAIL}=      Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_EMAIL_3FATOR}
        IF    '${CEP}' == '${true}'
            Inserir CEP 3º fator
            FOR    ${INDEX}    IN RANGE    1    11
                Sleep    1s
                ${MAE}=        Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_NOME_MAE_3FATOR}
                ${EMAIL}=      Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_EMAIL_3FATOR}
                IF    '${MAE}' == '${true}'
                    Inserir nome da mãe 3º fator
                    RETURN
                ELSE IF    '${EMAIL}' == '${true}'
                    Inserir e-mail 3º fator
                    RETURN
                ELSE
                    Run Keyword If    ${INDEX}>=11    Fail    Elemento Não encontrado.
                END
            END
        ELSE IF    '${MAE}' == '${true}'
            Inserir nome da mãe 3º fator
            FOR    ${INDEX}    IN RANGE    1    11
                Sleep    1s
                ${CEP}=        Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_CEP_3FATOR}
                ${EMAIL}=      Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_EMAIL_3FATOR}
                IF    '${CEP}' == '${true}'
                    Inserir CEP 3º fator
                    RETURN
                ELSE IF    '${EMAIL}' == '${true}'
                    Inserir e-mail 3º fator
                    RETURN
                ELSE
                    Run Keyword If    ${INDEX}>=11    Fail    Elemento Não encontrado.
                END
            END
        ELSE IF    '${EMAIL}' == '${true}'
            Inserir e-mail 3º fator
            FOR    ${INDEX}    IN RANGE    1    11
                Sleep    1s
                ${MAE}=        Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_NOME_MAE_3FATOR}
                ${CEP}=        Run Keyword And Return Status    Element Should Be Visible    ${SEGURANCA_CEP_3FATOR}
                IF    '${MAE}' == '${true}'
                    Inserir nome da mãe 3º fator
                    RETURN
                ELSE IF    '${CEP}' == '${true}'
                    Inserir CEP 3º fator
                    RETURN
                ELSE
                    Run Keyword If    ${INDEX}>=11    Fail    Elemento Não encontrado.
                END
            END
        ELSE
            Run Keyword If    ${INDEX}>=11    Fail    Elemento Não encontrado.
        END
    END

Quando transfiro valor fixo para outra conta    # PRECISA JÁ ESTAR COM TOKEN VALIDADO
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}
    Preencher dados bancários outra conta    ${banco}    ${agencia}    ${conta}    ${digito}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor fixo e finalizar transferência com senha incorreta

Inserir valor fixo e finalizar transferência com senha incorreta
    Inserir texto          ${TRANSFERIR_CAMPO_VALOR}     ${seguranca.valor}
    Clicar no botao        ${TRANSFERIR_BTN_CONTINUAR}
    Swipe para baixo
    Clicar no botao        ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Clicar no botao        ${SEGURANCA_TXT_SENHA}
    Verificar se elemento está visível    ${SEGURANCA_CAMPO_DIGITAR_SENHA}
    Press Keycode    10
    Press Keycode    10
    Press Keycode    10
    Press Keycode    10
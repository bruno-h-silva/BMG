*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${SEGURANCA_TXT_ESQUECI_A_SENHA}                        xpath=(//XCUIElementTypeStaticText[@name="Esqueci a senha"])[2]
${SEGURANCA_TXT_ATIVAR_TOKEN}                           xpath=//XCUIElementTypeStaticText[@name="view_info_ativar_token"]
${SEGURANCA_BTN_VAMOS_COMECAR}                          xpath=//XCUIElementTypeStaticText[contains(@name,"Vamos começar")]
${SEGURANCA_TXT_ESQUECI_A_SENHA}                        xpath=(//XCUIElementTypeStaticText[@name="Esqueci a senha"])[2]
${SEGURANCA_TXT_JA_E_CLIENTE}                           id=Você já é um cliente :)
${SEGURANCA_BTN_ACESSAR_MINHA_CONTA}                    id=ACESSAR MINHA CONTA
${SEGURANCA_INPUT_RESPOSTA_3FATOR}                      xpath=//XCUIElementTypeApplication[@name="QA"]/XCUIElementTypeWindow[1]/XCUIElementTypeOther[2]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeScrollView/XCUIElementTypeOther[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[1]/XCUIElementTypeOther
${SEGURANCA_CEP_3FATOR}                                 xpath=//XCUIElementTypeStaticText[@value="Qual é o CEP do seu endereço?"]
${SEGURANCA_NOME_MAE_3FATOR}                            xpath=//XCUIElementTypeStaticText[@value="Qual é o primeiro nome da sua mãe?"]
${SEGURANCA_EMAIL_3FATOR}                               xpath=//XCUIElementTypeStaticText[@value="Qual é o seu e-mail atual?"]
${SEGURANCA_INPUT_SENHA}                                xpath=(//XCUIElementTypeButton[@name="-"])[1]

*** Keywords ***
Ativar token sms - Esqueci minha senha
    Swipe para encontrar elemento    50    70    50    20    500    ${HOME_BTN_TOKEN_VAMOS_COMECAR}
    clicar no botao    ${HOME_BTN_TOKEN_ENVIAR_CODIGO}
    Inserir token SMS
    clicar no botao    ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR} 

Inserir CEP 3º fator
    Inserir texto      ${SEGURANCA_INPUT_RESPOSTA_3FATOR}    ${seguranca.cep_3fator}
    Clicar no botao    ${PAGAMENTO_BTN_ENVIAR}

Inserir nome da mãe 3º fator
    Inserir texto      ${SEGURANCA_INPUT_RESPOSTA_3FATOR}    ${seguranca.nome_mae_3fator}
    Clicar no botao    ${PAGAMENTO_BTN_ENVIAR}

Inserir e-mail 3º fator
    Inserir texto      ${SEGURANCA_INPUT_RESPOSTA_3FATOR}    ${seguranca.email_3fator}
    Clicar no botao    ${PAGAMENTO_BTN_ENVIAR}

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
Selecionar a transferencia agendada
    ${dia}=    Get Next Business Day    %d
    ${mes}=    Get Next Business Day    %b
    ${agendamento}=    ELEMENT_BY_TEXT_AND_FOLLOWING_SIBLING_BY_NAME    ${dia}    ${mes}
    Swipe Up to element    ${agendamento}
    Clicar no botao    ${agendamento}

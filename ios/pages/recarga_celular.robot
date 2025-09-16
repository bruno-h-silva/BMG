*** Settings ***
Resource    ../resources/base.robot


*** Variables ***
${RECARGA_BTN_RECARREGAR_MENU_HOME}                 xpath=//*[contains(@id,'Recarregar celular') or contains(@name,'Recarregar celular') or contains(@name,'Recarga de Celular')]
${RECARGA_TXT_ESCOLHA_OPERADORA}                    id=Escolha a operadora
${RECARGA_TXT_RECARGA_CELULAR}                      id=Recarga de Celular
${RECARGA_INPUT_CELULAR}                            id=tf_text_field
${RECARGA_BTN_CONTINUAR_PARA_OPERADORA}             id=Continuar para operadora
${RECARGA_BTN_MOSTRAR_SALDO}                        id=btn_toque_para_mostrar
${RECARGA_TXT_SALDO}                                xpath=//XCUIElementTypeStaticText[contains(@name,"R$")]
${RECARGA_BTN_CONTINUAR_REVISAO}                    id=Continuar para revisão
${RECARGA_BTN_CONTINUAR_PARA_SENHA}                 id=Continuar para senha
${RECARGA_TXT_RECARGA_CONCLUIDA}                    xpath=//XCUIElementTypeStaticText[contains(@name,"foi concluída")]
${RECARGA_BTN_MINHA_CONTA}                          id=btn_minha_conta
${RECARGA_BTN_NOVA_RECARGA}                         id=btn_nova_recarga
${RECARGA_BTN_VER_COMPROVANTES}                     id=Ver comprovante
${RECARGA_BTN_OPERADORA_VIVO}                       xpath=//XCUIElementTypeButton[@name="btn_vivo"]
${RECARGA_BTN_OPERADORA_CLARO}                      id=btn_claro
${RECARGA_TXT_HORA_RECARGA}                         xpath=(//XCUIElementTypeStaticText[contains(@name," às ")])[1]
${RECARGA_VOLTAR_COMPROVANTE}                       id=whiteBack
${RECARGA_BTN_COMPARTILHAR_COMPROVANTE}             id=Compartilhar comprovante
${RECARGA_BTN_COMPARTILHAR_COMPROVANTE_HOME}        id=Compartilhar
${RECARGA_BTN_EDITAR_VALOR_RECARGA}                 xpath=(//XCUIElementTypeStaticText[@name="Editar"])[3]
${RECARGA_BTN_COMPROVANTE_RECARGA}                  xpath=//XCUIElementTypeStaticText[@name="Recarga De Celular"]
${RECARGA_BTN_EDITAR_CELULAR}                       xpath=(//XCUIElementTypeButton[@name="btn_editar"])[1]
${RECARGA_BTN_EDITAR_OPERADORA}                     xpath=(//XCUIElementTypeButton[@name="btn_editar"])[2]
${RECARGA_BTN_AJUDA}                                xpath=//XCUIElementTypeStaticText[@name="Ajuda"]
${RECARGA_TXT_COLOCAR_CREDITO_WALKTHROUGH}          id=Agora você pode colocar crédito no celular de onde estiver
${RECARGA_BTN_EXTRATO}                              xpath=//XCUIElementTypeButton[@name="btn_consultar_extrato"]
${RECARGA_CELULAR_BTN_PROXIMO_BANNER}               xpath=//XCUIElementTypeButton[@name="roundedArrowRightOrange"]
${RECARGA_BTN_CONTATO}                              id=contato
${RECARGA_BTN_CONTATO_AGENDA}                       xpath=//XCUIElementTypeStaticText[contains(@name,"-")][1]
${RECARGA_TXT_NUMERO_RECARGA}                       xpath=//XCUIElementTypeTextField[contains(@value,"-")]
${BTN_PERMITIR_POPUP}                               xpath=//*[@name="Permitir" or @name="Allow" or @name="Ok" or @name="OK" or @name="ok"]


*** Keywords ***
Verificar se estou na home Recarga Celular
    FOR    ${INDEX}    IN RANGE    1    11
        Sleep    1s
        ${proximo}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_PROXIMO_TELA_AJUDA}
        ${pular}=    Run Keyword And Return Status    Element Should Be Visible    ${HOME_BTN_PULAR_DUDA}
        ${home}=    Run Keyword And Return Status    Element Should Be Visible    ${RECARGA_TXT_RECARGA_CELULAR}
        IF    '${pular}' == '${true}'
            Click Element    ${HOME_BTN_PULAR_DUDA}
        ELSE IF    '${proximo}' == '${true}'
            Click Element    ${PIX_BTN_PROXIMO_TELA_AJUDA}
        ELSE IF    '${home}' == '${true}'
            BREAK
        ELSE IF    ${INDEX}>=10
            Fail    Elemento Não encontrado.
        END
    END

Pegar horário recarga celular    # Salvo na variável ${hora_recarga}
    Verificar se elemento está visível    ${RECARGA_TXT_HORA_RECARGA}
    ${hora_recarga}=    Get Element Attribute    ${RECARGA_TXT_HORA_RECARGA}    name
    ${hora_recarga}=    Get Substring    ${hora_recarga}    start=14    end=18
    ${hora_recarga}=    Set Variable
    ...    //XCUIElementTypeStaticText[contains(@name,"${hora_recarga}")]//..//*[contains(@name,'Recarga')]
    Set Global Variable    ${hora_recarga}

Voltar para home após concluir recarga
    Clicar no botao    ${RECARGA_VOLTAR_COMPROVANTE}
    E clica em "minha conta"

Aceitar permissao de acesso a contatos
    FOR    ${INDEX}    IN RANGE    1    11
        Sleep    1s
        ${walkthrough}=    Run Keyword And Return Status    Element Should Be Visible    ${BTN_PERMITIR_POPUP}
        IF    '${walkthrough}' == '${true}'
            Clicar no botao    ${BTN_PERMITIR_POPUP}
            BREAK
        ELSE IF    ${INDEX}>=10
            BREAK
        END
    END

Pular walkthrough se presente na tela
    ${condition}=    Set Variable    ${true}
    WHILE    '${condition}' == '${true}'    limit=10s    on_limit=pass
        ${status}=    Run Keyword And Return Status
        ...    Element Should Be Visible
        ...    ${RECARGA_CELULAR_BTN_PROXIMO_BANNER}
        IF    '${status}' == '${true}'
            ${pular_walkthrough}=    BTN_BY_NAME    Pular
            Verificar se o texto está visível    Recarga de celular
            Scroll Right
            Click Element    ${pular_walkthrough}
            ${condition}=    Set Variable    ${false}
            BREAK
        END
    END

Realizo o fluxo do Walkthrough da recarga de celular
     ${condition}=    Set Variable    ${true}
    WHILE    '${condition}' == '${true}'    limit=10    on_limit=fail    on_limit_message=Elemento nao encontrado
        ${element}=    ELEMENT_BY_TEXT    Recarga feita
        ${status}=    Run Keyword And Return Status
        ...    Element Should Be Visible
        ...    ${element}
        IF    '${status}' == '${true}'
            ${condition}=    Set Variable    ${false}
            BREAK
        ELSE
            Scroll Right
        END
    END

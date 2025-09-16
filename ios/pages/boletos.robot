*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${BOLETOS_BTN_A_VENCER}                                xpath=//XCUIElementTypeOther[contains(@name,"A vencer")]
${BOLETOS_BTN_VENCIDOS}                                xpath=//XCUIElementTypeStaticText[contains(@name,"Vencidos")]
${BOLETOS_TXT_BOLETOS_EMITIDOS}                        xpath=//XCUIElementTypeStaticText[contains(@name,"boletos emitidos")]
${BOLETOS_LABEL_BOLETO_GERADO}                         xpath=//XCUIElementTypeStaticText[contains(@name,"BANCO BMG SA")][1]
${BOLETO_SELECT_MINHA_CONTA}                           id=Minha Conta
${BOLETO_SELECT_BMG_EMPRESAS}                          id=BMG EMPRESAS
${MENU_BTN_PAGAR}                                      id=Pagar
${BOLETO_BTN_ACESSAR}                                  id=Acessar
${BOLETO_ESCOLHER_PAGAMENTO}                           xpath=//XCUIElementTypeButton[@name="Escolher forma de pagamento"]
${BOLETO_CONFIRMAR_PAGAMENTO}                          id=Confirmar pagamento
${BOLETO_BTN_SALDO_DA_CONTA}                           xpath=//XCUIElementTypeStaticText[contains(@name,"Saldo da conta")]
${BOLETO_TXT_DIGITE_SENHA}                             xpath=//XCUIElementTypeStaticText[@name="Digite sua senha"]
${BOLETO_BTN_CONFIRMAR_SENHA}                          xpath=//XCUIElementTypeButton[@name="Confirmar"]
${BOLETO_MSG_BOLETO_PAGO_SUCESSO}                      xpath=//XCUIElementTypeStaticText[contains(@name,"Boleto pago com sucesso")]
${BOLETO_MSG_SALDO_INSUFICIENTE}                       xpath=//XCUIElementTypeStaticText[contains(@name,"Saldo insuficiente")]
${BOLETO_BTN_BOLETOS_VENCIDOS}                         xpath=//XCUIElementTypeStaticText[contains(@name,"Vencidos")]
${BOLETO_MSG_SALDO_INSUFICIENTE}                       xpath=//XCUIElementTypeStaticText[contains(@name,"Saldo insuficiente")]
${HOME_BTN_FAZER_DEPOSITO}                             id=Fazer depósito
${BOLETO_BTN_GERAR_BOLETO_DEPOSITO}                    id=btn_gerar_boleto_bancário
${BOLETO_TXT_BOLETO_GERADO_SUCESSO}                    id=Boleto bancário gerado com sucesso!
${BOLETO_BTN_COPIAR_CODIGO}                            id=btn_copiar_código
${BOLETO_BTN_BAIXAR_BOLETO}                            id=Baixar boleto
${BOLETO_TXT_COMPROVANTE_BOLETO_DEPOSITO}              xpath=//XCUIElementTypeStaticText[@name="Comprovante do${SPACE * 2}déposito por boleto"]
${BOLETO_CAMPO_DATA_DEPOSITO}                          xpath=//XCUIElementTypeStaticText[@name="Data de vencimento do Boleto"]//following-sibling::XCUIElementTypeTextField
${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}                  xpath=//XCUIElementTypeStaticText[@name="Continuar"]
${BOLETO_CBK_AGENDA_DATA_ESPECIFICA}                   xpath=//XCUIElementTypeStaticText[@name="Agendar data específica"]//preceding-sibling::XCUIElementTypeButton[contains(@name,"ckb")]
${BOLETO_BTN_CONFIRMAR_AGENDAMENTO}                    xpath=//XCUIElementTypeStaticText[@name="Confirmar agendamento"]
@{OPCOES_MENU_PAGAR}                                   Pix    Pagar conta    Transferir dinheiro    Sacar dinheiro    Recarregar celular    Boletos DDA    Ver comprovantes     Ver agendamentos    Débito automático
${BOLETOS_TITULO_MODAL_ACESSO}                         id=Boletos - DDA
${BOLETOS_BTN_VER_MEUS_BOLETOS}                        id=Ver meus boletos

*** Keywords ***
Digitar senha válida boletos
    Digitar a senha    @{caracteres_senha}
    Clicar no botao    ${BOLETO_BTN_CONFIRMAR_SENHA}

Pular modal Boletos DDA
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    1s
        ${MODAL}=       Run Keyword And Return Status    Element Should Be Visible    ${BOLETOS_TITULO_MODAL_ACESSO}
        ${BOLETOS}=     Run Keyword And Return Status    Element Should Be Visible    ${BOLETOS_TXT_BOLETOS_EMITIDOS}
        IF    '${MODAL}' == '${true}'
            Swipe Up to element    ${BOLETOS_BTN_VER_MEUS_BOLETOS}
            Click Element          ${BOLETOS_BTN_VER_MEUS_BOLETOS}
            Wait Until Element Is Visible    ${BOLETOS_TXT_BOLETOS_EMITIDOS}
            RETURN
        ELSE IF    '${BOLETOS}' == '${true}'
            RETURN
        ELSE IF    ${INDEX}>=15
            Fail    Elemento nao encontrado: ${BOLETOS_TXT_BOLETOS_EMITIDOS}
        END
    END
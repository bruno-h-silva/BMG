*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${PAGAMENTOS_BTN_DIGITAR_CODIGO_BARRAS}                    id=btn_digitar_código_de_barras
${PAGAMENTOS_CAMPO_DIGITE_CODIGO}                          id=tf_text_view
${PAGAMENTOS_TXT_DETALHE_TITULO}                           id=Detalhes do título
${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}                      id=btn_confirmar_pagamento
${PAGAMENTOS_TXT_CONFIRME_DADOS}                           xpath=//XCUIElementTypeStaticText[contains(@name,"Confirme os dados")]
${PAGAMENTOS_MSG_PAGA_SUCESSO}                             xpath=//XCUIElementTypeStaticText[contains(@name,"Sua conta foi paga")]
${PAGAMENTOS_MSG_PAGA_SUCESSO2}                            xpath=//XCUIElementTypeStaticText[contains(@name,"sucesso")]
${PAGAMENTOS_TXT_HORA_TRANSF}                              xpath=//XCUIElementTypeStaticText[contains(@name," | ")]
${PAGAMENTOS_BTN_MINHA_CONTA}                              xpath=//XCUIElementTypeScrollView/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[2]/XCUIElementTypeOther[6]/XCUIElementTypeOther[2]/XCUIElementTypeOther/XCUIElementTypeOther[1]/XCUIElementTypeButton
${PAGAMENTOS_LABEL_PAG_EXTRATO}                            xpath=(//XCUIElementTypeStaticText[contains(@name,"Pagamento Fatura Bmg")])[1]
${PAGAMENTOS_BTN_VER_COMPROVANTE}                          id=btn_ver_comprovante
${PAGAMENTOS_TXT_TITULO_COMPROVANTE}                       id=Dados do pagamento
${PAGAMENTO_BTN_ENVIAR}                                    id=btn_enviar
${PAGAMENTO_TXT_SENHA_INVALIDA}                            id=Senha não é válida.
${PAGAMENTO_BTN_CONFIRMA_AGENDAMENTO}                      id=btn_confirmar_agendamento
${PAGAMENTO_BTN_AGENDAMENTOS}                              id=Agendamentos
${PAGAMENTO_BTN_AGENDADO}                                  id=btn_pagamento_agendado
${PAGAMENTO_BTN_CANCELAR_AGENDAMENTO}                      id=CANCELAR AGENDAMENTO
${PAGAMENTO_TXT_CONFIRMACAO_CANCELAMENTO}                  id=Cancelamento de agendamento realizado com sucesso.
${PAGAMENTO_BTN_VOLTAR}                                    id=Voltar
${PAGAMENTO_TXT_CONFIRME_OS_DADOS}                         xpath=//XCUIElementTypeStaticText[@name="Confirme os dados abaixo:"]
${PAGAMENTOS_BTN_CODIGO_BARRAS}                            xpath=//XCUIElementTypeButton[@name="Código de barras"]

*** Keywords ***
Acessar pagar conta com código de barras
    Quando o cliente acessa o menu lateral
    E acessa “Pagar conta” com Código de barras

Inserir código de barras e continuar
    [Arguments]    ${cod_barras}
    Inserir texto      ${PAGAMENTOS_CAMPO_DIGITE_CODIGO}    ${cod_barras}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

Confirmar pagamento
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    Digitar a senha    @{caracteres_senha}

Pegar horário da Transferência    # Salvo na variável ${hora_transf}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_HORA_TRANSF}
    ${hora_transf}=    Get Element Attribute    ${PAGAMENTOS_TXT_HORA_TRANSF}    value
    ${hora_transf}     Get Substring    ${hora_transf}    start=13    end=18
    Set Global Variable    ${hora_transf}

Validar mensagem de conta em dia paga com sucesso
    Verificar se elemento está visível com tempo de espera    ${PAGAMENTOS_MSG_PAGA_SUCESSO}    ${TIMEOUT}
    Verificar se elemento está visível    ${PAGAMENTOS_MSG_PAGA_SUCESSO2}

Voltar para home após concluir pagamento
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_MINHA_CONTA}

Agendar pagamento
    [Documentation]    Agendar o pagamento do cliente | @param: texto | @EX: Hoje    Agendar
    [Arguments]    ${pagar_quando}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    IF    '${pagar_quando}' == 'Hoje'
        ${elemento}=    ELEMENT_BY_TEXT_AND_PRECEDING_SIBLING_BY_NAME    ${pagar_quando}   ckb__hoje
        Swipe para encontrar elemento    50     70     50    10    1000   ${elemento}
        Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
        Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
        Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    ELSE IF    '${pagar_quando}' == 'Agendar'
        ${dia}=    Get Next Business Day    %e
        ${proximo_dia_util}=    ELEMENT_BY_TEXT    ${dia}
        ${elemento}=    ELEMENT_BY_TEXT_AND_PRECEDING_SIBLING_BY_NAME    ${pagar_quando}   ckb__hoje
        Swipe para encontrar elemento    50     70     50    10    1000   ${elemento}
        Swipe para encontrar elemento    50     70     50    10    1000   ${proximo_dia_util}
        Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
        Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
        Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTO_BTN_CONFIRMA_AGENDAMENTO}
    END
    



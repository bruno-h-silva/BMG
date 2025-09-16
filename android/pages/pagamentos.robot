*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${HOME_PAGAMENTO_COD_BARRA}                            xpath=//android.widget.Button[@content-desc="Código de barras"]
${PAGAMENTOS_MSG_ERRO}                                 id=${prefixo_qa}/payment_error_subtitle_text_view
${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}                  id=${prefixo_qa}/confirmar_button
${PAGAMENTOS_BTN_COMPARTILHAR_COMPROVANTE}             id=${prefixo_qa}/comprovante_button
${PAGAMENTOS_CHKBOX_VENCIMENTO}                        id=${prefixo_qa}/no_vencimento_radio_button
${PAGAMENTOS_MSG_PAGA_SUCESSO}                         xpath=//android.widget.TextView[@text='Sua conta foi paga com sucesso!']
${PAGAMENTOS_MSG_AGENDADA_SUCESSO}                     id=${prefixo_qa}/textViewConfirmacaoPagamentoSuccessTitleSuccess
${PAGAMENTOS_MSG_SEM_SALDO}                            xpath=//android.widget.TextView[@text='Você não possui saldo para pagamento hoje.']
${PAGAMENTOS_TXT_DETALHE_TITULO}                       xpath=//android.widget.TextView[@text='Detalhes do título']
${PAGAMENTOS_RDBTN_NO_VENCIMENTO}					   id=${prefixo_qa}/no_vencimento_radio_button
${PAGAMENTOS_CHKBOX_AGENDAR}                           id=${prefixo_qa}/agendar_radio_button
${PAGAMENTOS_BTN_PROX_DIA_UTIL}                        xpath=(//android.widget.CheckedTextView[@enabled='true'])[1]
${PAGAMENTOS_BTN_PROX_DOIS_DIAS_UTEIS}                 xpath=(//android.widget.CheckedTextView[@enabled='true'])[2]
${PAGAMENTOS_BTN_VOLTAR_COMPROVANTE_AGENDAMENTO}	   id=${prefixo_qa}/voltar_button
${PAGAMENTOS_BTN_VER_AGENDAMENTOS}					   xpath=//android.view.View[@content-desc="Ver agendamentos"]
${PAGAMENTOS_TXT_PROCURAR_AGENDAMENTOS}                id=${prefixo_qa}/search_edit_text
${PAGAMENTOS_BTN_CANCELAR_AGENDAMENTOS}                id=${prefixo_qa}/cancelarAgendamento
${PAGAMENTOS_TXT_AGENDAMENTO_CANCELADO}                id=${prefixo_qa}/titulo_agendamento_textView
${PAGAMENTOS_TXT_AVISO_FINAL_DE_SEMANA}                id=${prefixo_qa}/alerta_text_view
${PAGAMENTOS_FECHAR_PAGAMENTO_SUCESSO}                 id=${prefixo_qa}/appCompatImageConfirmacaoPagamentoSuccessClose
${PAGAMENTOS_VER_MEU_EXTRATO}                          xpath=//android.widget.TextView[@text='Ver meu extrato']
${PAGAMENTOS_BTN_TOP_FECHAR}                           id=${prefixo_${ENV}}/fechar_image_view
${PAGAMENTOS_MINHA_CONTA}                              xpath=//android.widget.TextView[@text='Minha conta']

*** Keywords ***
Acessar pagar conta com código de barras
    Clicar no botao    ${HOME_BTN_PAGAR}
    Sleep    5s
    Clicar no botao    ${HOME_PAGAMENTO_COD_BARRA}
    Clicar no botao    ${BOLETO_BTN_DIGITAR_COD_BARRA}

Inserir código de barras e continuar
    [Arguments]    ${cod_barras}
    Inserir texto      ${BOLETO_INPUT_CODIGO_BARRAS}    ${cod_barras}
    Clicar no botao    ${BOLETO_BTN_CONTINUAR}

Confirmar pagamento
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}

Agendar pagamento
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_CHKBOX_VENCIMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}

Agendar pagamento próximo dia útil
    Verificar se elemento está visível                              ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_CHKBOX_AGENDAR}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_PROX_DIA_UTIL}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    
Agendar transferencia proximo dia util
    Verificar se elemento está visível                              ${PAGAMENTOS_BTN_PROX_DIA_UTIL}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_PROX_DIA_UTIL}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}

Agendar pagamento próximo dois dias uteis
    Verificar se elemento está visível                              ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_CHKBOX_AGENDAR}
    Swipe para baixo
    ${data_2dias}=    Pegar próximo dois dias uteis
    ${dia_portugues}=    Formatar mês e ano    ${data_2dias}
    ${mes_portugues}=    Set Variable    //android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.FrameLayout/android.view.ViewGroup/android.widget.ScrollView/android.widget.RelativeLayout/android.widget.LinearLayout/android.view.ViewGroup[1]/android.view.ViewGroup/com.prolificinteractive.materialcalendarview.MaterialCalendarView/android.widget.LinearLayout/android.widget.TextView[@text="${dia_portugues}"]
    ${dia}=    Set Variable    //android.widget.CheckedTextView[@text="${dia}"]
    Verificar se elemento está visível    ${BOLETO_CALENDARIO_PROXIMO_MES}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${mes_portugues}
    IF    '${status}' == '${true}'
        Clicar no botao        ${dia}
    ELSE IF    '${status}' == '${false}'
        Clicar no botao    ${BOLETO_CALENDARIO_PROXIMO_MES}
        Clicar no botao        ${dia}
    END
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}

Digitar a senha
    [Arguments]    ${senha}
    Verificar se elemento está visível     ${HOME_TXT_DIGITE_A_SENHA}
    Input Text Into Current Element    ${senha}

Validar mensagem de conta em dia paga com sucesso
    Verificar se elemento está visível com tempo de espera    ${PAGAMENTOS_MSG_PAGA_SUCESSO}    60

Validar mensagem de conta agendada com sucesso
    Verificar se elemento está visível com tempo de espera    ${PAGAMENTOS_MSG_AGENDADA_SUCESSO}    60

Voltar para home após concluir pagamento
    Clicar no botao    ${PAGAMENTOS_FECHAR_PAGAMENTO_SUCESSO}

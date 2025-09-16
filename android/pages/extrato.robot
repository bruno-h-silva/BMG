*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${EXTRATO_LABEL_1}                                    xpath=(//android.view.ViewGroup[@resource-id='${prefixo_${ENV}}/container_constraint_layout'])[1]
${EXTRATO_BTN_FILTRO}                                 xpath=//android.widget.ImageButton[@content-desc='Item menu']
${EXTRATO_FILTRO_PERIODO}                             xpath=//android.widget.TextView[@text='Filtrar por período']
${EXTRATO_FILTRO_DATA}                                xpath=//android.widget.TextView[@text='Filtrar por data']
${EXTRATO_FILTRO_ORDENAR_POR}                         xpath=//android.widget.TextView[@text='Ordenar por']
${EXTRATO_FILTRO_MAIS_RECENTES}                       id=${prefixo_${ENV}}/recentlyButton
${EXTRATO_PERIODO_7DIAS}                              id=${prefixo_${ENV}}/sevenDaysButton
${EXTRATO_PERIODO_15DIAS}                             id=${prefixo_${ENV}}/fifteenDaysButton
${EXTRATO_PERIODO_30DIAS}                             id=${prefixo_${ENV}}/thirtyDaysButton
${EXTRATO_PERIODO_60DIAS}                             id=${prefixo_${ENV}}/sixtyDaysButton
${EXTRATO_PERIODO_90DIAS}                             id=${prefixo_${ENV}}/ninetyDaysButton
${EXTRATO_PERIODO_120DIAS}                            id=${prefixo_${ENV}}/hundredTwentyDaysButton
${EXTRATO_PERIODO_150DIAS}                            id=${prefixo_${ENV}}/hundredFiftyDaysButton
${EXTRATO_PERIODO_180DIAS}                            id=${prefixo_${ENV}}/hundredEightDaysButton
${EXTRATO_APLICAR_FILTRO}                             id=${prefixo_${ENV}}/applyFilterButton
${EXTRATO_BTN_TUDO}                                   id=${prefixo_${ENV}}/filtro_tudo_button
${EXTRATO_BTN_ENTRADA}                                id=${prefixo_${ENV}}/filtro_entrada_button
${EXTRATO_BTN_SAIDA}                                  id=${prefixo_${ENV}}/filtro_saida_button
${EXTRATO_BTN_FUTURO}                                 id=${prefixo_${ENV}}/filtro_futuro_button
${EXTRATO_INPUT_PESQUISAR}                            id=${prefixo_${ENV}}/search_edit_text
${EXTRATO_TEXTVIEW_1_PIX}                             xpath=(//android.widget.TextView[@text="Envio pix"])[1]
${EXTRATO_SETA_COMPROVANTE}                           id=${prefixo_${ENV}}/arrow_image_view
${EXTRATO_COMPROVANTES}                               xpath=//android.widget.TextView[contains(@text,'Comprovante')]
${EXTRATO_CALENDARIO_BTN_ANTERIOR}                    xpath=//android.widget.ImageView[@content-desc='Go to previous']
${EXTRATO_CALENDARIO_MES_JUN2023}                     xpath=//android.widget.TextView[@text='Junho 2023']
${EXTRATO_CALENDARIO_DIA12}                           xpath=//android.widget.CheckedTextView[@text='12']
${EXTRATO_ENVIO_PIX_12JUN}                            xpath=//android.widget.TextView[@text='11:29']//following-sibling::android.widget.TextView[@text='Envio pix']
${PIX_VIEW_AGENDADO}                                  id=${prefixo_${ENV}}/textViewIdTransactionTicketPix
${EXTRATO_BTN_TOP_VOLTAR}                             id=${prefixo_${ENV}}/voltar_button
${EXTRATO_FUTURO_LABEL1}                              xpath=(//android.widget.TextView[@resource-id="${prefixo_qa}/descricao_text_view"])[1]
${EXTRATO_LABEL_TRANSF}                               xpath=(//android.widget.TextView[contains(@text,'Transf')])[1]

*** Keywords ***
Filtrar extrato por Período
    [Arguments]    ${elemento}
    Clicar no botao    ${EXTRATO_BTN_FILTRO}
    Clicar no botao    ${EXTRATO_FILTRO_PERIODO}
    Clicar no botao    ${elemento}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}

Filtrar por novo Período
    [Arguments]    ${elemento}
    Clicar no botao    ${EXTRATO_BTN_FILTRO}
    Clicar no botao    ${elemento}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}

Filtra por mais recentes
    Clicar no botao    ${EXTRATO_BTN_FILTRO}
    Clicar no botao    ${EXTRATO_FILTRO_PERIODO}
    Clicar no botao    ${EXTRATO_FILTRO_ORDENAR_POR}
    Clicar no botao    ${EXTRATO_FILTRO_MAIS_RECENTES}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}
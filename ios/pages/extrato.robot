*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${EXTRATO_LABEL_1}                                    id=btn_item
${EXTRATO_BTN_FILTRO}                                 xpath=//XCUIElementTypeApplication[@name="QA"]/XCUIElementTypeWindow[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[2]/XCUIElementTypeButton
${EXTRATO_FILTRO_PERIODO}                             id=Filtrar por período
${EXTRATO_FILTRO_DATA}                                id=Filtrar por data
${EXTRATO_FILTRO_ORDENAR_POR}                         id=Ordenar por
${EXTRATO_FILTRO_MAIS_RECENTES}                       id=${prefixo_${ENV}}/recentlyButton
${EXTRATO_PERIODO_7DIAS}                              id=btn_7_dias
${EXTRATO_PERIODO_15DIAS}                             id=btn_15_dias
${EXTRATO_PERIODO_30DIAS}                             id=btn_30_dias
${EXTRATO_PERIODO_60DIAS}                             id=btn_60_dias
${EXTRATO_PERIODO_90DIAS}                             id=btn_90_dias
${EXTRATO_PERIODO_120DIAS}                            id=btn_120_dias
${EXTRATO_PERIODO_150DIAS}                            id=btn_150_dias
${EXTRATO_PERIODO_180DIAS}                            id=btn_180_dias
${EXTRATO_APLICAR_FILTRO}                             id=Aplicar filtro
${EXTRATO_BTN_TUDO}                                   id=Tudo
${EXTRATO_BTN_ENTRADA}                                id=Entrada
${EXTRATO_BTN_SAIDA}                                  id=Saída
${EXTRATO_BTN_FUTURO}                                 id=Futuro
${EXTRATO_INPUT_PESQUISAR}                            xpath=//XCUIElementTypeTextField[@value="Procurar"]
${EXTRATO_TEXTVIEW_1_PIX}                             id=Envio Pix
${EXTRATO_SETA_COMPROVANTE}                           xpath=(//XCUIElementTypeImage[@name="gray_right"][@visible="true"])
${EXTRATO_COMPROVANTES}                               xpath=(//XCUIElementTypeStaticText[contains(@name,'Comprovante')])[2]
${EXTRATO_CALENDARIO_BTN_ANTERIOR}                    xpath=//android.widget.ImageView[@content-desc='Go to previous']
${EXTRATO_CALENDARIO_MES_JUN2023}                     id=junho 2023
${EXTRATO_CALENDARIO_DIA12}                           xpath=//android.widget.CheckedTextView[@text='12']
${EXTRATO_ENVIO_PIX_12JUN}                            xpath=//android.widget.TextView[@text='11:29']//following-sibling::android.widget.TextView[@text='Envio pix']
${PIX_VIEW_AGENDADO}                                  xpath=//android.view.ViewGroup[2]/android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]
${EXTRATO_BTN_TOP_VOLTAR}                             id=${prefixo_${ENV}}/voltar_button
${EXTRATO_FUTURO_LABEL1}                              xpath=(//android.widget.TextView[@resource-id="${prefixo_${ENV}}/descricao_text_view"])[1]
${EXTRATO_LABEL_TRANSF}                               xpath=(//android.widget.TextView[contains(@text,'Transf')])[1]
${EXTRATO_BTN_FECHAR_PIX}                             id=white fat close
${EXTRATO_BTN_VOLTAR_PIX}                             xpath=//XCUIElementTypeApplication[@name="QA"]/XCUIElementTypeWindow[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeScrollView/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[1]/XCUIElementTypeOther
${EXTRATO_LABEL_EXTRATO}                              id=Extrato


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
    Clicar no botao    ${EXTRATO_FILTRO_PERIODO}
    Clicar no botao    ${elemento}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}

Filtra por mais recentes
    Clicar no botao    ${EXTRATO_BTN_FILTRO}
    Clicar no botao    ${EXTRATO_FILTRO_PERIODO}
    Clicar no botao    ${EXTRATO_FILTRO_ORDENAR_POR}
    Clicar no botao    ${EXTRATO_FILTRO_MAIS_RECENTES}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}

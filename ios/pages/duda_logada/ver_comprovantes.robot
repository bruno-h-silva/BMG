*** Variables ***
${DUDA_BTN_ULTIMOS_15_DIAS}                         id=btn_últimos_15_dias
${DUDA_BTN_ULTIMOS_30_DIAS}                         id=btn_últimos_30_dias
${DUDA_BTN_OUTRA_DATA}                              id=btn_outra_data
${DUDA_BTN_CANCELAR_COMPROVANTES}                   id=btn_cancelar
${DUDA_BTN_CALENDARIO}                              id=btn_calendário
${DUDA_BTN_MINHA_CONTA}                             id=Minha conta
${DUDA_BTN_CALENDARIO_OK}                           xpath=//XCUIElementTypeApplication[@name="QA"]/XCUIElementTypeWindow[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[2]/XCUIElementTypeOther/XCUIElementTypeOther[2]/XCUIElementTypeOther/XCUIElementTypeButton[2]
${DUDA_TXT_COMPROVANTE_PAGAMENTO}                   xpath=(//XCUIElementTypeStaticText[@name="Comprovante de pagamento"][@visible="true"])[1]
${DUDA_TXT_COMPROVANTE_TRANSACAO}                   xpath=//XCUIElementTypeStaticText[@name="Segue o comprovante da sua transação:"]
${DUDA_BTN_COMPARTILHAR_COMPROVANTE}                id=btn_compartilhar
${DUDA_BTN_COMPARTILHAR_AIRDROP}                    xpath=//XCUIElementTypeStaticText[@name="AirDrop"]
${DUDA_BTN_COMPARTILHAR_EMAIL}                      xpath=//XCUIElementTypeStaticText[contains(@name,"mail")]
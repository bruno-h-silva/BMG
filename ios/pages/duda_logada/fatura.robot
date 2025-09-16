*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_FATURA_TXT_VIEW_LIMITE_INDISPONIVEL}               xpath=(//XCUIElementTypeStaticText[@name="Limite indisponível"][@visible="true"])
${DUDA_FATURA_TXT_VIEW_VER_LIMITE_CARTAO}                 xpath=(//XCUIElementTypeStaticText[@name="Ver limite do cartão"][@visible="true"])
${DUDA_FATURA_TXT_VIEW_LIMITE_GERAL_DISPONIVEL}           xpath=(//XCUIElementTypeStaticText[@name="Cartões"][@visible="true"])
${DUDA_TEXT_VIEW_HOME_CARTOES}                            xpath=(//XCUIElementTypeStaticText[@name="Agora só falta o seu cartão"][@visible="true"])
${DUDA_FATURA_TXT_VIEW_VER_FATURA}                        xpath=(//XCUIElementTypeStaticText[@name="Ver fatura"][@visible="true"])
${DUDA_FATURA_TXT_VIEW_ALTERAR_DIA_VENCIMENTO}            xpath=(//XCUIElementTypeStaticText[@name="Alterar dia do vencimento"][@visible="true"])[2]
${DUDA_FATURA_TXT_VIEW_CARTAO_ALTERAR_VENCIMENTO}         xpath=(//XCUIElementTypeStaticText[@name="Escolha um cartão"][@visible="true"])
${DUDA_FATURA_BTN_PAGAR_FATURA}                           xpath=(//XCUIElementTypeStaticText[@name="Pagar fatura"][@visible="true"])
${DUDA_FATURA_BTN_LIBERACAO_LIMITE_CREDITO}               xpath=(//XCUIElementTypeStaticText[@name="Liberação do limite de crédito"][@visible="true"])      
${DUDA_FATURA_BTN_VER_MEUS_CARTOES}                       xpath=(//XCUIElementTypeStaticText[@name="Ver meus cartões"][@visible="true"])  
${DUDA_FATURA_BTN_ANTECIPAR_PAGAMENTO_CARTAO}             xpath=(//XCUIElementTypeStaticText[@name="Antecipar pagamento da fatura"][@visible="true"])
${DUDA_FATURA_BTN_ALTERAR_DIA_VENCIMENTO}                 xpath=(//XCUIElementTypeStaticText[@name="Alterar dia do vencimento"][@visible="true"])

*** Keywords ***

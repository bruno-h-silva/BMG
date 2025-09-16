*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_1}         xpath=(//XCUIElementTypeStaticText[@name="Pedir cartão adicional"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_2}         xpath=(//XCUIElementTypeStaticText[@name="Pedir cartão adicional"][@visible="true"])[3]
${DUDA_CARTOES_TXT_VIEW_CARTAO_ADICIONAL_NAO_CHEGOU}      xpath=(//XCUIElementTypeStaticText[@name="Cartão adicional não chegou"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_FALAR_COM_ATENDENTE}              xpath=(//XCUIElementTypeStaticText[@name="Falar com atendente"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_MENU_CARTOES}	                  xpath=(//XCUIElementTypeStaticText[@name="Menu de cartões"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL}	                  xpath=(//XCUIElementTypeStaticText[@name="Menu inicial"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_MENU_PRINCIPAL}	                  xpath=(//XCUIElementTypeStaticText[@name="Menu principal"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_IR_PARA_CARTOES}                  xpath=(//XCUIElementTypeStaticText[@name="Ir para home de cartões"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_FINALIZAR}		                  xpath=(//XCUIElementTypeStaticText[@name="Finalizar"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_FAQ}                              id=${prefixo_${ENV}}/texto_text_view
${DUDA_CARTOES_TXT_VIEW_VER_EXTRATO_CARTAO}               xpath=(//XCUIElementTypeStaticText[@name="Ver extrato do cartão"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_LIMITE_CARTAO}                    xpath=(//XCUIElementTypeStaticText[@name="Limite do cartão"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_COMPRA_NAO_RECONHECIDA}           xpath=(//XCUIElementTypeStaticText[@name="Compra não reconhecida"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_BLOQUEAR_DESBOQUEAR}              xpath=(//XCUIElementTypeStaticText[@name="Bloquear/desbloquear cartão"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_RASTREIO_ENTREGA}                 xpath=(//XCUIElementTypeStaticText[@name="Rastreio de entrega"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_VER_SOBRE_BENEFICIOS}             xpath=(//XCUIElementTypeStaticText[@name="Ver sobre benefícios"][@visible="true"])
${DUDA_CARTOES_TXT_VIEW_ALTERAR_SENHA_CARTAO}             xpath=(//XCUIElementTypeButton[@name="btn_Alterar_senha_do_cartão"][@visible="true"])
${DUDA_CARTOES_CARTAO_CREDITO}                            xpath=(//XCUIElementTypeStaticText[@name="Bmg Multi"][@visible="true"])
${DUDA_CARTOES_ALTERAR_SENHA_AGORA}                       xpath=(//XCUIElementTypeButton[@value="Alterar senha agora"][@visible="true"])
${DUDA_CARTOES_ALTERAR_SENHA_DO_CARTAO}                   id=btn_alterar_senha_do_cartão
${DUDA_CARTOES_ALTERAR_SENHA_DEPOIS}                      xpath=(//XCUIElementTypeButton[@value="Alterar mais tarde"][@visible="true"])
${DUDA_CARTOES_FALAR_DUDA}			             	      xpath=(//XCUIElementTypeButton[@value="Falar com a Duda"][@visible="true"])
${DUDA_CARTOES_IR_PARA_CARTOES}			             	  xpath=(//XCUIElementTypeStaticText[@name='Ir para área de cartões'][@visible="true"])
${DUDA_CARTOES_MAIS_INFORMACOES}			          	  xpath=(//XCUIElementTypeStaticText[@name='Mais informações sobre meus cartões'][@visible="true"])
${DUDA_CARTOES_LABEL_HOME_CARTOES}			          	  xpath=(//XCUIElementTypeImage[contains(@name,"Bmg Multi")][@visible="true"])
${DUDA_BTN_MENU_DE_CARTOES}                               xpath=(//XCUIElementTypeStaticText[@name="Menu de cartões"][@visible="true"])
${DUDA_BTN_QUERO_SOLICITAR}                               xpath=(//XCUIElementTypeStaticText[@name="Quero solicitar"][@visible="true"])
${DUDA_BTN_IR_PARA_HOME_DE_CARTOES}                       xpath=(//XCUIElementTypeStaticText[@name="Ir para home de cartões"][@visible="true"])
${DUDA_BTN_CARTAO_EM_PREPARACAO}                          xpath=//XCUIElementTypeStaticText[@name="Bmg Multi"][@visible="true"]
${DUDA_BTN_SOLICITAR_CARTAO_CREDITO}                      xpath=//XCUIElementTypeStaticText[@name="Solicitar cartão de crédito"][@visible="true"]
${DUDA_TXT_TELA_CARTOES}                                  id=Cartões
*** Keywords ***
Pedir cartão adicional
    Clicar no botao                     ${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_1}     
    Swipe para baixo
    Clicar no botao                     ${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_2} 

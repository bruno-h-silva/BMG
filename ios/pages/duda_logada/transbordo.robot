*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
#DUDA TRANSBORDO
${DUDA_TRANSBORDO_TXT_VIEW_GROUP_SEGUIR_BUSCA}               xpath=//android.view.ViewGroup[2]/android.view.ViewGroup/android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[1]/android.view.ViewGroup/android.widget.TextView
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_CARTAO_CREDITO}             xpath=(//XCUIElementTypeStaticText[@name="Cartão de crédito"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_MEU_CARTAO_NAO_CHEGOU}      xpath=//XCUIElementTypeStaticText[@name="Meu cartão não chegou"]
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_OK_CONTINUAR}               xpath=(//XCUIElementTypeStaticText[@name="Ok, continuar"][@visible="true"])
${DUDA_TRANSBORDO_BTN_CARTAO_DE_CREDITO}                     xpath=(//XCUIElementTypeStaticText[@name="Cartão de crédito"][@visible="true"])
${DUDA_TRANSBORDO_BTN_EMPRESTIMO_CONSIGNADO}                 xpath=(//XCUIElementTypeStaticText[@name="Empréstimo consignado"][@visible="true"])
${DUDA_TRANSBORDO_BTN_INFORMACOE_E_SERVICO}                  xpath=(//XCUIElementTypeStaticText[@name="Informações sobre serviços/produtos"][@visible="true"])
${DUDA_TRANSBORDO_BTN_INVESTIMENTO}                          xpath=(//XCUIElementTypeStaticText[@name="Investimento"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_TERMO_ACEITE}               xpath=//android.widget.TextView[contains(@text,'Li e concordo com os termos')]
${DUDA_TRANSBORDO_TXT_VIEW_SUCESSO}                          xpath=(//XCUIElementTypeStaticText[contains(@name,"está tudo certo e em breve você vai receber uma mensagem em seu Whatsapp")][@visible="true"])
${DUDA_TRANSBORDO_RECICLER_VIEW}                             id=${prefixo_${ENV}}/recyclerView
${DUDA_TRANSBORDO_BTN_VOLTAR}                                xpath=//android.widget.ImageButton[@content-desc="Voltar"]
${DUDA_TRANSBORDO_ACTION_BAR}                                id=${prefixo_${ENV}}/action_bar_title_text
${DUDA_TRANSBORDO_OUTRO_MOTIVO}                              xpath=//XCUIElementTypeStaticText[(contains(@name,'Outro motivo')) or (contains(@name,'Outro Motivo'))]
${DUDA_TRANSBORDO_TXT_VIEW_EMPRESTIMO_CONSIGNADO}            xpath=//android.widget.TextView[contains(@text,'Empréstimo consignado')]
${DUDA_TRANSBORDO_TXT_VIEW_CONSULTAR_EMPRESTIMO}             xpath=(//XCUIElementTypeStaticText[@name="Consultar meu empréstimo"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_2_VIA_FATURA}               xpath=(//XCUIElementTypeStaticText[@name="Solicitar 2ª via de fatura"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_AUMENTAR_LIMITE_CREDITO}          xpath=(//XCUIElementTypeStaticText[@name="Aumentar limite de crédito"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_SOLICITAR_FUNCAO_CREDITO}         xpath=(//XCUIElementTypeStaticText[@name="Solicitar função de crédito"][@visible="true"]) 
${DUDA_TRANSBORDO_TXT_VIEW_MUNDOBMG_LOJA}                    xpath=(//XCUIElementTypeStaticText[@name="Mundo Bmg - Loja virtual"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_NOVO_EMPRESTIMO}                  xpath=(//XCUIElementTypeStaticText[@name="Solicitar novo empréstimo"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_PERDI_MEU_CARTAO}                 xpath=(//XCUIElementTypeStaticText[@name="Perdi meu cartão"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_CONTESTAR_COMPRA}                 xpath=(//XCUIElementTypeStaticText[@name="Contestar compra"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_VALOR_DIFERENTE}                  xpath=(//XCUIElementTypeStaticText[@name="Valor diferente do contratado"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_NAO_RECONHECO}                    xpath=(//XCUIElementTypeStaticText[@name="Não reconheço um empréstimo"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_RENEGOCIACAO}                     xpath=(//XCUIElementTypeStaticText[@name="Renegociação"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_INVESTIMENTO_BMG}                 xpath=(//XCUIElementTypeStaticText[@name="Opções de investimento do Bmg"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_SERV_BASICOS_CONTA}               xpath=(//XCUIElementTypeStaticText[@name="Serviços básicos da conta"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_MEU_PLANO}                        xpath=(//XCUIElementTypeStaticText[@name="Meu plano"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_BOLETO_DEPOSITO}                  xpath=(//XCUIElementTypeStaticText[@name="Boleto depósito"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_POUPA_PRA_MIM}                    xpath=(//XCUIElementTypeStaticText[@name="Poupa pra Mim"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_CASHBACK}                         xpath=(//XCUIElementTypeStaticText[@name="Cashback"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_CANCELAR_CONTA}                   xpath=(//XCUIElementTypeStaticText[@name="Cancelar conta"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_FALAR_COM_ATENDENTE}              xpath=//android.widget.TextView[@text="Falar com atendente"]
${DUDA_TRANSBORDO_TXT_VIEW_ORIENTACOES_INVESTIR}             xpath=(//XCUIElementTypeStaticText[@name="Preciso de orientações para investir"][@visible="true"])
${DUDA_TRANSBORDO_TXT_AGORA_NAO}                             xpath=//android.widget.Button[@text="Agora não"]
${DUDA_TRANSBORDO_TXT_VIEW_INFORMACOES_INVESTIMENTO}         xpath=(//XCUIElementTypeStaticText[@name="Informações sobre meu investimento"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_SACAR}                xpath=(//XCUIElementTypeStaticText[@name="Não consigo sacar investimento"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_COMO_SACAR}                       xpath=(//XCUIElementTypeStaticText[@name="Como sacar um investimento"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_DUVIDAS_CADASTRO}                 xpath=(//XCUIElementTypeStaticText[@name="Dúvidas no cadastro"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_INVESTIR}             xpath=(//XCUIElementTypeStaticText[@name="Não consigo investir"][@visible="true"])
${DUDA_TRANSBORDO_TXT_VIEW_ATENDIMENTO_WHATSAPP}             xpath=(//XCUIElementTypeStaticText[@name="Atendimento por WhatsApp"][@visible="true"])
${DUDA_TRANSBORDO_BTN_QUERO_FALAR_ATENDENTE}			     xpath=(//XCUIElementTypeStaticText[@name="Falar com atendente"][@visible="true"])
${DUDA_TRANSBORDO_BTN_EXCLUSIVO_INVESTIMENTOS}		         xpath=(//XCUIElementTypeButton[@name="btn_Exclusivo_para_Investimento"][@visible="true"])
${DUDA_TRANSBORDO_BTN_FALAR_ESPECIALISTA}                    xpath=(//XCUIElementTypeStaticText[@name="Falar com especialista"][@visible="true"])
${DUDA_TRANSBORDO_BTN_APP_APRESENTANDO_ERROS}                xpath=(//XCUIElementTypeStaticText[@name="O App está apresentando erros"][@visible="true"])
${DUDA_TRANSBORDO_BTN_DUDA_NAO_ENTENDEU}                     xpath=(//XCUIElementTypeStaticText[@name="A Duda não entendeu"][@visible="true"])
${DUDA_TRANSBORDO_BTN_FALAR_COM_ATENDENTE}                   xpath=(//XCUIElementTypeStaticText[@name="Falar com atendente"][@visible="true"])
${DUDA_TRANSBORDO_BTN_FALAR_COM_BMG}                         xpath=(//XCUIElementTypeStaticText[@name="Falar com o Bmg"][@visible="true"])
${DUDA_TRANSBORDO_BTN_QUERO_FALAR_COM_ALGUEM}                xpath=(//XCUIElementTypeStaticText[@name="Quero falar com alguém"][@visible="true"])
${DUDA_TRANSBORDO_TXTVIEW_SO_CHAMAR}                         xpath=(//XCUIElementTypeStaticText[@name="Tudo bem! Se precisar, é só chamar!"][@visible="true"])
${DUDA_TRANSBORDO_BTN_PEDIR_CARTAO_ADICIONAL}                xpath=(//XCUIElementTypeStaticText[@name="Pedir cartão adicional"][@visible="true"])
*** Keywords ***
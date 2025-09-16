*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
#DUDA TRANSBORDO
${DUDA_TRANSBORDO_TXT_VIEW_GROUP_SEGUIR_BUSCA}               xpath=//android.view.ViewGroup[2]/android.view.ViewGroup/android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[1]/android.view.ViewGroup/android.widget.TextView
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_CARTAO_CREDITO}             xpath=//android.widget.TextView[@text="Cartão de crédito"]
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_MEU_CARTAO_NAO_CHEGOU}      xpath=//android.widget.TextView[@text="Meu cartão não chegou"]
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_OK_CONTINUAR}               xpath=//android.widget.TextView[@text='Ok, continuar']
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_TERMO_ACEITE}               xpath=//android.widget.TextView[contains(@text,'Li e concordo com os termos')]
${DUDA_TRANSBORDO_TXT_VIEW_SUCESSO}                          xpath=//android.widget.TextView[contains(@text,'está tudo certo e em breve você vai receber uma mensagem em seu Whatsapp')]
${DUDA_TRANSBORDO_RECICLER_VIEW}                             id=${prefixo_qa}/recyclerView
${DUDA_TRANSBORDO_BTN_VOLTAR}                                xpath=//android.widget.ImageButton[@content-desc="Voltar"]
${DUDA_TRANSBORDO_ACTION_BAR}                                id=${prefixo_qa}/action_bar_title_text
${DUDA_TRANSBORDO_OUTRO_MOTIVO}                              xpath=//android.widget.TextView[@text="Outro motivo"]
${DUDA_TRANSBORDO_TXT_VIEW_EMPRESTIMO_CONSIGNADO}            xpath=//android.widget.TextView[contains(@text,'Empréstimo consignado')]
${DUDA_TRANSBORDO_TXT_VIEW_CONSULTAR_EMPRESTIMO}             xpath=//android.widget.TextView[contains(@text,'Consultar meu empréstimo')]
${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_2_VIA_FATURA}               xpath=//android.widget.TextView[contains(@text,'via de fatura')]
${DUDA_TRANSBORDO_TXT_VIEW_AUMENTAR_LIMITE_CREDITO}          xpath=//android.widget.TextView[@text="Aumentar limite de crédito"]
${DUDA_TRANSBORDO_TXT_VIEW_SOLICITAR_FUNCAO_CREDITO}         xpath=//android.widget.TextView[@text="Solicitar função de crédito"]   
${DUDA_TRANSBORDO_TXT_VIEW_INFORMACOES_SOBRE_SEVICOS}        xpath=//android.widget.TextView[@text="Informações sobre serviços/produtos"]     
${DUDA_TRANSBORDO_TXT_VIEW_MUNDOBMG_LOJA}                    xpath=//android.widget.TextView[@text="Mundo Bmg - Loja virtual"] 
${DUDA_TRANSBORDO_TXT_VIEW_NOVO_EMPRESTIMO}                  xpath=//android.widget.TextView[@text="Solicitar novo empréstimo"]
${DUDA_TRANSBORDO_TXT_VIEW_PERDI_MEU_CARTAO}                 xpath=//android.widget.TextView[@text="Perdi meu cartão"]
${DUDA_TRANSBORDO_TXT_VIEW_CONTESTAR_COMPRA}                 xpath=//android.widget.TextView[@text="Contestar compra"]
${DUDA_TRANSBORDO_TXT_VIEW_VALOR_DIFERENTE}                  xpath=//android.widget.TextView[@text="Valor diferente do contratado"]
${DUDA_TRANSBORDO_TXT_VIEW_NAO_RECONHECO}                    xpath=//android.widget.TextView[@text="Não reconheço um empréstimo"]
${DUDA_TRANSBORDO_TXT_VIEW_RENEGOCIACAO}                     xpath=//android.widget.TextView[@text="Renegociação"]
${DUDA_TRANSBORDO_TXT_VIEW_INVESTIMENTO_BMG}                 xpath=//android.widget.TextView[@text="Opções de investimento do Bmg"]
${DUDA_TRANSBORDO_TXT_VIEW_SERV_BASICOS_CONTA}               xpath=//android.widget.TextView[@text="Serviços básicos da conta"]
${DUDA_TRANSBORDO_TXT_VIEW_MEU_PLANO}                        xpath=//android.widget.TextView[@text="Meu plano"]
${DUDA_TRANSBORDO_TXT_VIEW_BOLETO_DEPOSITO}                  xpath=//android.widget.TextView[@text="Boleto depósito"]
${DUDA_TRANSBORDO_TXT_VIEW_POUPA_PRA_MIM}                    xpath=//android.widget.TextView[@text="Poupa pra Mim"]
${DUDA_TRANSBORDO_TXT_VIEW_CASHBACK}                         xpath=//android.widget.TextView[@text="Cashback"]
${DUDA_TRANSBORDO_TXT_VIEW_CANCELAR_CONTA}                   xpath=//android.widget.TextView[@text="Cancelar conta"]
${DUDA_TRANSBORDO_TXT_VIEW_FALAR_COM_ATENDENTE}              xpath=//android.widget.TextView[@text="Falar com atendente"]
${DUDA_TRANSBORDO_TXT_VIEW_ORIENTACOES_INVESTIR}             xpath=//android.widget.TextView[@text="Preciso de orientações para investir"]
${DUDA_TRANSBORDO_TXT_AGORA_NAO}                             xpath=//android.widget.Button[@text="Agora não"]
${DUDA_TRANSBORDO_TXT_VIEW_INFORMACOES_INVESTIMENTO}         xpath=//android.widget.TextView[@text="Informações sobre meu investimento"]
${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_SACAR}                xpath=//android.widget.TextView[@text="Não consigo sacar investimento"]
${DUDA_TRANSBORDO_TXT_VIEW_COMO_SACAR}                       xpath=//android.widget.TextView[@text="Como sacar um investimento"]
${DUDA_TRANSBORDO_TXT_VIEW_DUVIDAS_CADASTRO}                 xpath=//android.widget.TextView[@text="Dúvidas no cadastro"]
${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_INVESTIR}             xpath=//android.widget.TextView[@text="Não consigo investir"]
${DUDA_TRANSBORDO_TXT_VIEW_ATENDIMENTO_WHATSAPP}             xpath=//android.widget.TextView[@text="Atendimento por WhatsApp"]
${DUDA_TRANSBORDO_BTN_QUERO_FALAR_ATENDENTE}			     xpath=//android.widget.Button[@text="Quero falar com atendente"]
${DUDA_TRANSBORDO_BTN_EXCLUSIVO_INVESTIMENTOS}		         xpath=//android.widget.Button[@text="Exclusivo para Investimento"]
${DUDA_TRANSBORDO_BTN_FALAR_ESPECIALISTA}                    xpath=//android.widget.Button[@text="Falar com especialista"]

*** Keywords ***
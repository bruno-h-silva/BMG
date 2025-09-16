*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_1}         xpath=//androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[6]/android.view.ViewGroup/android.view.ViewGroup/android.widget.TextView
${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_2}         xpath=//android.view.ViewGroup/android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[3]/android.view.ViewGroup/android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[1]/android.view.ViewGroup/android.view.ViewGroup/android.widget.TextView
${DUDA_CARTOES_TXT_VIEW_CARTAO_ADICIONAL_NAO_CHEGOU}      xpath=//android.widget.TextView[@text="Cartão adicional não chegou"]
${DUDA_CARTOES_TXT_VIEW_FALAR_COM_ATENDENTE}              xpath=//android.widget.TextView[@text="Falar com atendente"]
${DUDA_CARTOES_CONTINUAR_ATENDIMENTO}                     id=${prefixo_qa}/primary_button
${DUDA_CARTOES_BTN_AGORA_NAO}                             id=${prefixo_qa}/secundary_button
${DUDA_CARTOES_TXT_VIEW_MENU_CARTOES}	                  xpath=//android.widget.TextView[@text="Menu de cartões"]
${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL}	                  xpath=//android.widget.TextView[@text="Menu Inicial"]
${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL2}	                  xpath=//android.widget.TextView[@text="Menu inicial"]
${DUDA_CARTOES_TXT_VIEW_MENU_PRINCIPAL}	                  xpath=//android.widget.TextView[@text="Menu principal"]
${DUDA_CARTOES_TXT_VIEW_IR_PARA_CARTOES}                  xpath=//android.widget.TextView[@text="Ir para home de cartões"]
${DUDA_CARTOES_TXT_VIEW_FINALIZAR}		                  xpath=//android.widget.TextView[@text="Finalizar"]
${DUDA_CARTOES_TXT_VIEW_FAQ}                              id=${prefixo_qa}/texto_text_view
${DUDA_CARTOES_TXT_VIEW_VER_EXTRATO_CARTAO}               xpath=//android.widget.TextView[@text="Ver extrato do cartão"]
${DUDA_CARTOES_TXT_VIEW_LIMITE_CARTAO}                    xpath=//android.widget.TextView[@text="Limite do cartão"]
${DUDA_CARTOES_TXT_FATURA}                                xpath=//android.widget.TextView[@text="Fatura"]
${DUDA_CARTOES_TXT_CARTAO}                                xpath=//android.widget.TextView[@text="Cartão"]
${DUDA_CARTOES_TXT_VIEW_COMPRA_NAO_RECONHECIDA}           xpath=//android.widget.TextView[@text="Compra não reconhecida"]
${DUDA_CARTOES_TXT_VIEW_BLOQUEAR_DESBOQUEAR}              xpath=//android.widget.TextView[@text="Bloquear/desbloquear cartão"]
${DUDA_CARTOES_TXT_VIEW_RASTREIO_ENTREGA}                 xpath=//android.widget.TextView[@text="Rastreio de entrega"]
${DUDA_CARTOES_TXT_VIEW_VER_SOBRE_BENEFICIOS}             xpath=//android.widget.TextView[@text="Ver sobre benefícios"]
${DUDA_CARTOES_TXT_VIEW_ALTERAR_SENHA_CARTAO}             xpath=//android.widget.Button[@text="Alterar senha do cartão"] 
${DUDA_CARTOES_CARTAO_CREDITO}                            id=${prefixo_qa}/card_escolha_cartoes
${DUDA_CARTOES_ALTERAR_SENHA_AGORA}                       id=${prefixo_qa}/primary_button
${DUDA_CARTOES_ALTERAR_SENHA_DEPOIS}                      id=${prefixo_qa}/secundary_button
${DUDA_CARTOES_FALAR_DUDA}			             	      id=${prefixo_qa}/btn_quick_reply
${DUDA_CARTOES_IR_PARA_CARTOES}			             	  xpath=//android.widget.Button[@text='Ir para área de cartões']
${DUDA_CARTOES_MAIS_INFORMACOES}			          	  xpath=//android.widget.Button[@text='Mais informações sobre meus cartões']
${DUDA_CARTOES_LABEL_HOME_CARTOES}			          	  xpath=//android.widget.ImageView[contains(@content-desc,"Bmg Multi")]
${DUDA_CARTAO_VIRTUAL_SOLICITAR_CARTAO}                   xpath=//android.widget.TextView[@text='Solicitar cartão de crédito']
${DUDA_CARTAO_VIRTUAL_SABER_MAIS}                         xpath=//android.widget.TextView[@text='Saber mais']
${DUDA_CARTAO_VIRTUAL_2VIA}                               xpath=//android.widget.TextView[@text='Pedir 2ª via do cartão']

*** Keywords ***
Pedir cartão adicional
    Clicar no elemento                     ${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_1}     
    Sleep                                   5
    Clicar no elemento                     ${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_2}  

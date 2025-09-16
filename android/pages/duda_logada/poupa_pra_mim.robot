*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_TEXTVIEW_FAQ}                    xpath=//android.widget.TextView[contains(@text,"vi aqui e você não está poupando com o Poupa pra Mim.")]
${DUDA_BTN_MAIS_INF}                    xpath=//android.widget.TextView[@text="Mais informações"]
${DUDA_BTN_SAIR}                        xpath=//android.widget.TextView[@text="Sair"]
${DUDA_BTN_AVALIAR_INF}                 xpath=//android.widget.Button[@text="Avaliar informação"]
${DUDA_TEXTVIEW_SABIA}                  xpath=//android.widget.TextView[contains(@text,"Sabia que com ele você tem um cofrinho virtual 💰 gratuito para te ajudar a economizar?")]
${DUDA_BTN_ATIVAR_POUPA_PRA_MIM}        xpath=//android.widget.Button[@text="Ativar Poupa pra Mim"]
${DUDA_BTN_SABER_MAIS}                  xpath=//android.widget.Button[@text="Saber mais"]
${DUDA_BTN_POUPA_SAIR}                  xpath=//android.widget.Button[@text="Sair"]
${DUDA_TEXTVIEW_QUER_UM_JEITO}          xpath=//android.widget.TextView[contains(@text,"Quer um jeito mais fácil para guardar dinheiro? Por isso nós criamos o Poupa Pra Mim, um serviço que te mostrará que poupar pode ser tão fácil quanto jogar moedas num cofrinho!")]
${DUDA_TEXTVIEW_A_CADA_COMPRA}          xpath=//android.widget.TextView[contains(@text,"A cada compra que você realizar, seja no débito ou no crédito, nós guardaremos o troco em um cofrinho virtual criado exclusivamente para a sua conta.")]
${DUDA_TEXTVIEW_COMO_ASSIM}             xpath=//android.widget.TextView[contains(@text,"Como assim? É simples: os centavos de todas transações são arredondados para o próximo valor inteiro e esses valores são automaticamente poupados.")]
${DUDA_TEXTVIEW_NOVO_POUPA_PRA_MIM}     id=${prefixo_qa}/walkthroughInformationTitleTextView
${DUDA_BTN_PULA_ADESAO}                 id=${prefixo_qa}/textViewWalkthroughSkipAdesaoPPM
${DUDA_BTN_TERMO_ADESAO}                xpath=(//android.widget.TextView[@text="Termos de adesão"])[1]
${DUDA_TEXTVIEW_CERTEZA_CANCELAR}       xpath=//android.widget.TextView[contains(@text,"Tem certeza de que quer cancelar o Poupa pra Mim? ☹️")]
${DUDA_TEXTVIEW_SO_COM_POUPA_PRA_MIM}    xpath=//android.widget.TextView[contains(@text,"Só com o Poupa pra Mim você arredonda os centavos de todas as suas transações pra começar a poupar sem perceber e com isso, conseguir alcançar seus sonhos e objetivos. Usou a conta, poupou dinheiro.")]
${DUDA_BTN_PAUSAR_POUPA_PRA_MIM}        xpath=//android.widget.TextView[@text="Pausar Poupa pra mim"]
${DUDA_BTN_RESGATAR_BENEFICIO}          xpath=//android.widget.TextView[@text="Resgatar benefício"]
${DUDA_BTN_CONFIRMAR_CANCELAMENTO}      id=${prefixo_qa}/buttonConfirm
${DUDA_TEXTVIEW_ARREDONDAMENTO}         xpath=(//android.widget.TextView[@text="Arredondar Transações"])[1]
${DUDA_BTN_CANCELAR_POUPAPRAMIM}        xpath=//android.widget.TextView[@text="Cancelar Poupa pra mim"]
${DUDA_BTN_POUPAPRAMIM_CANCELAR}        xpath=//android.widget.Button[@text='Cancelar Poupa pra mim' and @resource-id='${prefixo_qa}/btn_quick_reply']
${VIDEO_YOUTUBE}                        xpath=//android.view.ViewGroup[@content-desc="Inscreva-se em Banco Bmg."]
${DUDA_BTN_POUPA_PRA_MIM_PAUSAR}        xpath=//android.widget.Button[@text='Pausar Poupa pra mim' and @resource-id='br.com.bancobmg.bancodigital.qa:id/btn_quick_reply']
${DUDA_TEXTVIEW_AJUSTE}                 xpath=//android.widget.TextView[@text="Ajustes"]
${DUDA_BTN_BENEFICIO_RESGATAR}          xpath=//android.widget.Button[@text='Resgatar benefício' and @resource-id='br.com.bancobmg.bancodigital.qa:id/btn_quick_reply']
${DUDA_TEXTVIEW_RESGATE}                xpath=//android.widget.TextView[@text="Resgatar dinheiro"]
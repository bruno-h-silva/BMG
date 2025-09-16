*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_TEXTVIEW_FAQ}                    xpath=(//XCUIElementTypeStaticText[contains(@label,"vi aqui e você não está poupando com o Poupa pra Mim.")][@visible="true"])
${DUDA_BTN_MAIS_INF}                    xpath=(//XCUIElementTypeStaticText[@label="Mais informações"][@visible="true"])
${DUDA_BTN_SAIR}                        xpath=(//XCUIElementTypeStaticText[@label="Sair"][@visible="true"])
${DUDA_BTN_AVALIAR_INF}                 xpath=//android.widget.Button[@text="Avaliar informação"]
${DUDA_TEXTVIEW_SABIA}                  xpath=(//XCUIElementTypeStaticText[contains(@name,"Sabia que com ele você tem um cofrinho virtual 💰 gratuito para te ajudar a economizar?")])[2]
${DUDA_BTN_SABER_MAIS}                  id=Saber mais
${DUDA_TEXTVIEW_QUER_UM_JEITO}          xpath=(//XCUIElementTypeStaticText[contains(@label,"Quer um jeito mais fácil para guardar dinheiro? Por isso nós criamos o Poupa Pra Mim, um serviço que te mostrará que poupar pode ser tão fácil quanto jogar moedas num cofrinho!")][@visible="true"])
${DUDA_TEXTVIEW_A_CADA_COMPRA}          xpath=(//XCUIElementTypeStaticText[contains(@label,"A cada compra que você realizar, seja no débito ou no crédito, nós guardaremos o troco em um cofrinho virtual criado exclusivamente para a sua conta.")][@visible="true"])
${DUDA_TEXTVIEW_COMO_ASSIM}             xpath=(//XCUIElementTypeStaticText[contains(@label,"Como assim? É simples: os centavos de todas transações são arredondados para o próximo valor inteiro e esses valores são automaticamente poupados.")][@visible="true"])
${DUDA_TEXTVIEW_NOVO_POUPA_PRA_MIM}     id=${prefixo_${ENV}}/walkthroughInformationTitleTextView
${DUDA_BTN_PULA_ADESAO}                 id=Pular
${DUDA_BTN_TERMO_ADESAO}                id=Termos de adesão
${DUDA_TEXTVIEW_CERTEZA_CANCELAR}       xpath=(//XCUIElementTypeStaticText[contains(@label,"Tem certeza de que quer cancelar o Poupa pra Mim?")][@visible="true"])
${DUDA_BTN_PAUSAR_POUPA_PRA_MIM}        xpath=(//XCUIElementTypeStaticText[@name="Pausar Poupa pra mim"][@visible="true"])
${DUDA_BTN_CONFIRMAR_CANCELAMENTO}      id=Quero cancelar o Poupa pra Mim
${DUDA_TEXTVIEW_SO_COM_POUPA_PRA_MIM}   xpath=(//XCUIElementTypeStaticText[contains(@label,"Só com o Poupa pra Mim você arredonda os centavos de todas as suas transações pra começar a poupar sem perceber e com isso, conseguir alcançar seus sonhos e objetivos. Usou a conta, poupou dinheiro.")][@visible="true"])
${DUDA_TEXTVIEW_ARREDONDAMENTO}         xpath=(//XCUIElementTypeStaticText[@name="Arredondar transações"])[1]
${DUDA_BTN_POUPA_SAIR}                  xpath=(//XCUIElementTypeButton[@name="btn_sair"][@visible="true"])
${DUDA_BTN_ATIVAR_POUPA_PRA_MIM}        xpath=(//XCUIElementTypeButton[@name="btn_ativar_poupa_pra_mim"][@visible="true"])
${DUDA_BTN_RESGATAR_BENEFICIO}          xpath=(//XCUIElementTypeButton[@name="btn_resgatar_benefício"][@visible="true"])
${DUDA_BTN_CANCELAR_POUPA_PRA_MIM}      xpath=(//XCUIElementTypeButton[@name="btn_cancelar_poupa_pra_mim"][@visible="true"])
${DUDA_BTN_POUPA_PRA_MIM_PAUSAR}        xpath=(//XCUIElementTypeButton[@name="btn_pausar_poupa_pra_mim"][@visible="true"])
${DUDA_BTN_POUPAPRAMIM_CANCELAR}        id=btn_Cancelar_Poupa_pra_mim
${VIDEO_YOUTUBE}                        xpath=//XCUIElementTypeStaticText[@name="Como ativar o Poupa Pra Mim no meu_BMG"]
${DUDA_TEXTVIEW_AJUSTE}                 id=Configurações
${DUDA_OPCAO_RESGATAR_BENEFICIO}        xpath=(//XCUIElementTypeStaticText[@name="Resgatar benefício"][@visible="true"])
${DUDA_OPCAO_CANCELAR_POUPA_PRA_MIM}    xpath=(//XCUIElementTypeStaticText[@label="Cancelar Poupa pra mim"][@visible="true"])
${DUDA_TEXTVIEW_RESGATE}                xpath=//XCUIElementTypeStaticText[@name="Resgatar"]
${WALKTHROUGH_POUPA_TEXT}               xpath=//XCUIElementTypeStaticText[@name="Novo Poupa pra Mim"]
${WALKTHROUGH_POUPA_BTN_NEXT}           xpath=//XCUIElementTypeButton[@name="roundedArrowRightOrange"]

*** Keywords ***
E passo pelo o walktrough do Poupa pra mim
    Wait Until Element Is Visible             ${WALKTHROUGH_POUPA_TEXT}
    Repeat Keyword    3    Clicar no botao    ${WALKTHROUGH_POUPA_BTN_NEXT}
    
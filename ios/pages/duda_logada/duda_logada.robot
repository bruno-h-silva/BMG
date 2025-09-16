*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${HOME_ACESSAR_DUDA}                          id=Duda
${DUDA_BTN_OPCAO_MINHA_CONTA}                 xpath=(//XCUIElementTypeStaticText[@name="Minha conta"][@visible="true"])
${DUDA_BTN_OPCAO_PIX}                         xpath=(//XCUIElementTypeStaticText[@name="Pix"][@visible="true"])
${DUDA_BTN_OPCAO_INVESTIR}                    xpath=(//XCUIElementTypeStaticText[@name="Investir"][@visible="true"])
${DUDA_BTN_OPCAO_CANCELAMENTOS}               xpath=(//XCUIElementTypeStaticText[@name="Cancelamentos"][@visible="true"])
${DUDA_INPUT_TEXT}                            id=btn_message
${DUDA_BTN_ENVIAR_MENSAGEM}                   id=btn_send
${DUDA_BTN_CONTINUAR_ATENDIMENTO}             xpath=//XCUIElementTypeButton[@name="btn_continuar_atendimento"][@visible="true"]
${DUDA_BTN_LOJA_VIRTUAL}                      id=${prefixo_${ENV}}/primary_button
${DUDA_BTN_AGORA_NAO}                         xpath=(//XCUIElementTypeButton[@name="btn_agora_não"][@visible="true"])
${DUDA_BTN_CANCELAR}                          id=${prefixo_${ENV}}/btn_quick_reply
${DUDA_BTN_FALAR_COM_DUDA}                    xpath=(//XCUIElementTypeButton[@name="btn_falar_com_a_duda"][@visible="true"])
${DUDA_BTN_FINALIZAR}                         xpath=//android.widget.Button[@text="Finalizar"]
${DUDA_OPCAO_FINALIZAR}                       xpath=(//XCUIElementTypeStaticText[@name="Finalizar"][@visible="true"])
${DUDA_BTN_OUTROS_INVESTIMENTOS}              xpath=(//XCUIElementTypeStaticText[@name="Conhecer outros investimentos"][@visible="true"])
${DUDA_BTN_VOLTAR_AO_MENU_PRINCIPAL}          xpath=(//XCUIElementTypeStaticText[@name="Voltar ao menu principal"][@visible="true"])
${DUDA_ICONE}                                 id=${prefixo_${ENV}}/avatar_duda_image_view
${DUDA_TEXTO_FAQ}                             id=${prefixo_${ENV}}/texto_text_view
${DUDA_BTN_VAMOS_COMECAR_TOKEN}               id=Vamos começar
${DUDA_BTN_OK_ENTENDI_TOKEN}                  id=btn_ok,_entendi
${DUDA_CVV_TOKEN}                             xpath=(//XCUIElementTypeOther[@name="digito_1"])[1]   
${DUDA_BTN_HINT}                              xpath=(//XCUIElementTypeButton[@name="imgInfo"][@visible="true"])
${DUDA_BTN_FALAR_COM_ATENDENTE}               xpath=(//XCUIElementTypeStaticText[@name="Falar com atendente"][@visible="true"])
${DUDA_BTN_COMPRA_NAO_RECONHECIDA}            xpath=(//XCUIElementTypeStaticText[@name="Compra não reconhecida"][@visible="true"])
${DUDA_BTN_SABER_MAIS_SOBRE_PORTABILIDADE}    xpath=(//XCUIElementTypeStaticText[@name="Saber mais sobre Portabilidade"][@visible="true"])
${DUDA_BTN_SABER_MAIS_SOBRE_SEGURANCA}        xpath=(//XCUIElementTypeStaticText[@name="Saber mais sobre segurança Bmg"][@visible="true"])
${DUDA_BTN_VER_MEUS_INVESTIMENTOS}            xpath=(//XCUIElementTypeStaticText[@name="Ver investimentos"][@visible="true"])
${DUDA_TXT_VIEW_HOME_INVESTIMENTOS}	          xpath=(//XCUIElementTypeStaticText[@name="Investir"][@visible="true"])
${DUDA_BTN_BUSCAR_POR_AGENCIA_LOJA}           xpath=(//XCUIElementTypeStaticText[@name="Buscar por agência ou loja"][@visible="true"])
${DUDA_MODAL_COMPRAS_APROXIMACAO}             xpath=(//XCUIElementTypeStaticText[@name="Compras por aproximação"][@visible="true"])
${DUDA_OK_ENTENDI}                            xpath=(//XCUIElementTypeStaticText[@name"Ok, entendi"][@visible="true"])
${DUDA_BTN_QUERO_CONFIGURAR}                  xpath=(//XCUIElementTypeStaticText[@name="Quero configurar"][@visible="true"])
${DUDA_BTN_CONFIGURAR_BIOMETRIA}              xpath=(//XCUIElementTypeStaticText[@name="Configurar biometria"][@visible="true"])
${DUDA_TXT_ACESSE_SUA_CONTA_COMODIDADE}       id=Acesse sua conta com mais comodidade
${DUDA_BTN_BAIXAR_SALDO_ANUAL}                xpath=(//XCUIElementTypeButton[@name="btn_BAIXAR"][@visible="true"])
${DUDA_DOC_SALDO_ANUAL}                       xpath=(//*[contains(@name,"61.186.680/0050-52")][@visible="true"])[3]
${DUDA_BTN_FALAR_COM_CONSULTOR}               xpath=(//XCUIElementTypeStaticText[@name="Falar com consultor"][@visible="true"])
${DUDA_BTN_QUERO_SABER_MAIS}                  xpath=(//XCUIElementTypeButton[@name="btn_Quero_saber_mais"][@visible="true"])
${DUDA_FUNCIONALIDADE_LOJA_VIRTUAL}           xpath=(//XCUIElementTypeStaticText[contains(@name, 'Olá, você')][@visible="true"])
${DUDA_BTN_IR_PARA_LOJA}                      xpath=(//XCUIElementTypeButton[@name="btn_Ir_para_loja_virtual"][@visible="true"])
${DUDA_BTN_SAIBA_MAIS}                        xpath=(//XCUIElementTypeStaticText[@name="Saiba mais"][@visible="true"])
${DUDA_BTN_NAME_SABER_MAIS}                   xpath=(//XCUIElementTypeStaticText[@name="Saber mais"][@visible="true"])
${DUDA_BTN_LOJAS_HELP}                        xpath=(//XCUIElementTypeButton[@name="btn_Buscar_uma_loja_help!"][@visible="true"])
${DUDA_BTN_CONHECER_EMPRESTIMOS}              xpath=(//XCUIElementTypeButton[@name="btn_Conhecer_os_empréstimos"][@visible="true"])
${DUDA_BTN_IR_PRO_SITE_HELP}                  xpath=(//XCUIElementTypeButton[@name="btn_Ir_pro_site_help!"][@visible="true"])
${DUDA_BTN_COMO_FUNCIONA}                     xpath=(//XCUIElementTypeStaticText[@name="Como funciona?"][@visible="true"])
${DUDA_BTN_QUERO_PARTICIPAR}                  xpath=(//XCUIElementTypeStaticText[@name="Quero participar"][@visible="true"])
${DUDA_BTN_CONHECER_PARCEIROS}                xpath=(//XCUIElementTypeStaticText[@name="Conhecer parceiros"][@visible="true"])
${DUDA_BTN_CADASTRAR_MEUS_BOLETOS}            xpath=(//XCUIElementTypeStaticText[@name="Cadastrar meus boletos - DDA"][@visible="true"])
${DUDA_BTN_AVALIAR_INFORMACAO}                xpath=(//XCUIElementTypeStaticText[@name="Avaliar informação"][@visible="true"])
${DUDA_BTN_SITE_CAIXA}                        xpath=(//XCUIElementTypeStaticText[@name="Site CAIXA"][@visible="true"])
${DUDA_BTN_ATENDIMENTO_WHATS}                 xpath=(//XCUIElementTypeStaticText[@name="Atendimento por WhatsApp"][@visible="true"])
${DUDA_BTN_QUERO_FAZER_UMA_RECARGA}           xpath=(//XCUIElementTypeStaticText[@name="Quero fazer uma recarga"][@visible="true"])
${DUDA_BTN_PRIMEIRO_ACESSO}                   xpath=(//XCUIElementTypeStaticText[@name="Primeiro acesso"][@visible="true"])
${DUDA_BTN_PERGUNTAS_E_RESPOSTAS}             xpath=(//XCUIElementTypeStaticText[@name="Perguntas e respostas"][@visible="true"])
${DUDA_BTN_ACESSAR_PORTAL}                    xpath=(//XCUIElementTypeStaticText[@name="Acessar Portal de renegociação"][@visible="true"])
${DUDA_BTN_COMPRA_NAO_RECONHECIDA}            xpath=(//XCUIElementTypeStaticText[@name="Compra não reconhecida"][@visible="true"])
@{MENU_EXTRATO_CONTRA_CHEQUE}                 Conta Corrente    Cartões    Investimentos    Cashback    Poupa Pra Mim
${PIX_MODAL_MEUS_CONTATOS_PIX}                id=Meus contatos Pix
${DUDA_BTN_FAZER_TRANSFERENCIA}               xpath=(//XCUIElementTypeButton[@name="btn_fazer_transferência"][@visible="true"])
${DUDA_BTN_ENVIAR_PIX}                        xpath=(//XCUIElementTypeButton[@name="btn_enviar_pix"][@visible="true"])
${DUDA_BTN_FAZER_TRANSFERENCIA_AGORA_NAO}     xpath=(//XCUIElementTypeButton[@name="btn_agora_não"][@visible="true"])
${DUDA_CARTOES_TXT_VER_MEUS_CARTOES}	      xpath=(//XCUIElementTypeStaticText[@name="Ver meus cartões"][@visible="true"])
${DUDA_BTN_CADASTRAR_CHAVE}	                  xpath=(//XCUIElementTypeStaticText[@name="Cadastrar chave"][@visible="true"])
@{LISTA_OPCOES_LIMITES_CARTOES}               Ver limite do cartão    Solicitar aumento de limite    Limite indisponível    Outros Limites    Menu inicial

*** Keywords ***
Acessar duda
    Wait Until Element Is Visible              ${HOME_ACESSAR_DUDA}    ${TIMEOUT}           
    Click Element                              ${HOME_ACESSAR_DUDA}

Cancelar pesquisa na duda
    Wait Until Element Is Visible              ${DUDA_BTN_CANCELAR}    ${TIMEOUT}           
    Click Element                              ${DUDA_BTN_CANCELAR}

Acessar loja virtual
    Wait Until Element Is Visible              ${DUDA_BTN_LOJA_VIRTUAL}    ${TIMEOUT}           
    Click Element                              ${DUDA_BTN_LOJA_VIRTUAL}

Pular loja virtual 
    Wait Until Element Is Visible              ${DUDA_BTN_AGORA_NAO}    ${TIMEOUT}           
    Click Element                              ${DUDA_BTN_AGORA_NAO}

Selecionar opcao minha conta
    Wait Until Element Is Visible              ${DUDA_BTN_OPCAO_MINHA_CONTA}    ${TIMEOUT}           
    Click Element                              ${DUDA_BTN_OPCAO_MINHA_CONTA}

Selecionar opcao pix
    Wait Until Element Is Visible              ${DUDA_BTN_OPCAO_PIX}    ${TIMEOUT}           
    Click Element                              ${DUDA_BTN_OPCAO_PIX}

Selecionar opcao investir
    Wait Until Element Is Visible              ${DUDA_OPCAO_INVESTIR}    ${TIMEOUT}           
    Click Element                              ${DUDA_OPCAO_INVESTIR}

Selecionar opcao cancelamentos
    clicar no botao                            ${DUDA_OPCAO_CANCELAMENTOS} 

Digitar na Duda
    [Arguments]                                ${pesquisa_duda}
    Clicar no botao    ${DUDA_INPUT_TEXT}                 
    Input Text                                 ${DUDA_INPUT_TEXT}    	    ${pesquisa_duda} 
    Click Element                              ${DUDA_BTN_ENVIAR_MENSAGEM}
 
Validar acesso a tela
    [Arguments]                       ${tela}
    Wait Until Page Contains          ${tela}            ${TIMEOUT}

Clicar na opcao finalizar
    Wait Until Element Is Visible              ${DUDA_OPCAO_FINALIZAR}    ${TIMEOUT}          
    Click Element                              ${DUDA_OPCAO_FINALIZAR}

Clicar na opcao Outros investimentos
    Wait Until Element Is Visible              ${DUDA_BTN_OUTROS_INVESTIMENTOS}    ${TIMEOUT}          
    Click Element                              ${DUDA_BTN_OUTROS_INVESTIMENTOS}

Clicar na opcao voltar ao menu principal
    Wait Until Element Is Visible              ${DUDA_BTN_VOLTAR_AO_MENU_PRINCIPAL}    ${TIMEOUT}          
    Click Element                              ${DUDA_BTN_VOLTAR_AO_MENU_PRINCIPAL}

Swipe para encontrar elemento
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    11
            Sleep    1s
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS}' == '${true}'
                Click Element    ${elemento}
                Exit For Loop
            ELSE
                Swipe By Percent      ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
    Run Keyword If    ${INDEX}>=10    Fail    Elemento ${elemento} não encontrado.


Swipe para encontrar elemento por coordenadas
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    11
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS}' == '${true}'
                Click Element    ${elemento}
                Exit For Loop
            ELSE
                Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
    Run Keyword If    ${INDEX}>=10    Fail    Elemento ${elemento} não encontrado.

Swipe para validar elemento por coordenadas
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    11
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS}' == '${true}'
                Exit For Loop
            ELSE
                Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
    Run Keyword If    ${INDEX}>=10    Fail    Elemento ${elemento} não encontrado.


Swipe para encontrar elemento duda
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    11
            ${STATUS}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${elemento}    timeout=5s
            IF    '${STATUS}' == '${true}'
                Click Element    ${elemento}
                Exit For Loop
            ELSE
                Do Swipe By Percent       ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
    Run Keyword If    ${INDEX}>=10    Fail    Elemento ${elemento} não encontrado.

Validar se os botões do menu estão visiveis
    Wait Until Element Is Visible        ${DUDA_BTN_OPCAO_MINHA_CONTA}     
    Page Should Contain Element          ${DUDA_BTN_OPCAO_MINHA_CONTA}
    Page Should Contain Element          ${DUDA_BTN_OPCAO_PIX}
    Page Should Contain Element          ${DUDA_BTN_OPCAO_INVESTIR}
    Page Should Contain Element          ${DUDA_BTN_OPCAO_CANCELAMENTOS}

Aceitar operação    Wait Until Element Is Visible      ${DUDA_BTN_LOJA_VIRTUAL}
    Click Element                      ${DUDA_BTN_LOJA_VIRTUAL}

Recusar operação
    Wait Until Element Is Visible      ${DUDA_BTN_AGORA_NAO}
    Click Element                      ${DUDA_BTN_AGORA_NAO}

Swipe para encontrar elemento com sleep no click
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    11
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}    5s
            IF    '${STATUS}' == '${true}'
                Clicar no botao com sleep    ${elemento}    5s
                Exit For Loop
            ELSE
                Do Swipe By Percent      ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
     Run Keyword If    ${INDEX}>=10    Fail    Elemento Não encontrado: ${elemento}

Validar lista de opções 
   [Arguments]                   @{opcoes}
   FOR    ${texto}    IN         @{opcoes}
   Validar mensagem         ${texto}
   END

Seguir para o token CVV Duda
    [Arguments]    ${cvv}
    Clicar no botao                       ${DUDA_BTN_VAMOS_COMECAR_TOKEN} 
    Clicar no botao                       ${DUDA_BTN_OK_ENTENDI_TOKEN}
    Inserir texto                         ${DUDA_CVV_TOKEN}    ${cvv}

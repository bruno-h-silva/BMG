*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${HOME_ACESSAR_DUDA}                  xpath=//android.widget.Button[@content-desc="Duda"]
${DUDA_BTN_OPCAO_MINHA_CONTA}         xpath=//android.widget.TextView[@text="Minha conta"]
${DUDA_BTN_OPCAO_PIX}                 xpath=//android.widget.TextView[@text="Pix"]
${DUDA_BTN_OPCAO_INVESTIR}            xpath=//android.widget.TextView[@text="Investir"]
${DUDA_BTN_OPCAO_CANCELAMENTOS}       xpath=//android.widget.TextView[@text="Cancelamentos"]
${DUDA_TXT_HINT_LAYOUT}               id=${prefixo_qa}/constraintLayoutHint 
${DUDA_INPUT_TEXT}                    id=${prefixo_qa}/input
${DUDA_BTN_HINT}                      id=${prefixo_qa}/informacao_image_button
${DUDA_BTN_ENVIAR_MENSAGEM}           id=${prefixo_qa}/action_image_view
${DUDA_BTN_LOJA_VIRTUAL}              id=${prefixo_qa}/primary_button
${DUDA_BTN_AGORA_NAO}                 id=${prefixo_qa}/secundary_button
${DUDA_BTN_CANCELAR}                  id=${prefixo_qa}/btn_quick_reply
${DUDA_BTN_COMPROVANTE_15_DIAS}       xpath=//android.widget.Button[@content-desc="Últimos 15 dias"]
${DUDA_BTN_COMPARTILHAR}              id=${prefixo_qa}/compartilhar
${DUDA_BTN_FINALIZAR}                 xpath=//android.widget.Button[@text="Finalizar"]
${DUDA_OPCAO_FINALIZAR}               xpath=//android.widget.TextView[@text="Finalizar"]
${DUDA_BTN_OUTROS_INVESTIMENTOS}      xpath=//android.widget.TextView[@text="Conhecer outros investimentos"]
${DUDA_BTN_VOLTAR_AO_MENU_PRINCIPAL}  xpath=//android.widget.TextView[@text="Voltar ao menu principal"]
${DUDA_ICONE}                         id=${prefixo_qa}/avatar_duda_image_view
${DUDA_TEXTO_FAQ}                     id=${prefixo_qa}/texto_text_view
${DUDA_BTN_QUERO_SABER_MAIS_LGPD}     xpath=//android.widget.Button[@text='Quero saber mais']
${DUDA_FUNCIONALIDADE_LOJA_VIRTUAL}   xpath=//android.widget.TextView[contains(@text, 'Olá, você')]
${DUDA_BUSCAR_LOJAS_HELP}             xpath=//android.widget.Button[@text="Buscar uma loja help!"]
${DUDA_BTN_CONHECER_EMPRESTIMOS}      xpath=//android.widget.Button[@text="Conhecer os empréstimos"]
${DUDA_BTN_IR_SITE_HELP}              xpath=//android.widget.Button[@text="Ir pro site help!"]
${DUDA_TXT_VIEW_CESTA_SERVICOS}       xpath=//android.widget.TextView[@text="Cesta de serviços"]
${DUDA_TXT_VIEW_CESTA_DIGITAL}        xpath=//android.widget.TextView[@text="Conta digital"]  
${DUDA_TXT_VIEW_AJUDA_APP}            id=${prefixo_qa}/search_edit_text
${DUDA_OK_ENTENDI}                    xpath=//android.widget.Button[@content-desc="Ok, entendi"]
${DUDA_BTN_IR_LOJA_VIRTUAL}           xpath=//android.widget.Button[@text='Ir para loja virtual']
${DUDA_BTN_SAIBA_MAIS_LOJA_VIRTUAL}   xpath=//android.widget.Button[@text='Saiba mais']
${DUDA_MODAL_COMPRAS_APROXIMACAO}     xpath=//android.widget.Button[@content-desc="Compras por aproximação"]
${DUDA_BTN_VER_INVESTIMENTOS}         xpath=//android.widget.TextView[@text="Ver investimentos"]
${DUDA_TXT_FAQ_LCI_LCA}               id=${prefixo_qa}/texto_text_view
${DUDA_BTN_FALAR_CONSULTOR}           xpath=//android.widget.TextView[@text='Falar com consultor']
${DUDA_TXT_VIEW_HOME_INVESTIMENTOS}	  xpath=//android.widget.TextView[@text="Investir"]
${DUDA_TXT_VIEW_VOLTAR_MENU_PRINCIPAL}	  xpath=//android.widget.TextView[@text="Voltar ao menu principal"]
${DUDA_TXT_VIEW_HOME_FINALIZAR}	      xpath=//android.widget.TextView[@text="Finalizar"]
${DUDA_BTN_VER_MEU_EXTRATO}           xpath=//android.widget.TextView[@text="Ver meu extrato PPM"]
${DUDA_BTN_ATIVAR_POUPA_PEDAGIO}      xpath=//android.widget.TextView[@text="Ativar Poupa pra Mim"]
${DUDA_BTN_BAIXAR_SALDO_ANUAL}        xpath=//android.widget.Button[@text="Baixar"]
${DUDA_DOC_SALDO_ANUAL}               xpath=//*[contains(@content-desc, 'CNPJ: 61.186.680/0050-52')]
@{FINANCIAMENTO_LISTA_1}	              Cartão Consignado 	    Cartão Consignado Benefício		Empréstimo com garantia		Empréstimo Consignado		Empréstimo Dinheiro Extra		Empréstimo Pessoal no Cartão		Saque Aniversário FGTS		Mais sobre empréstimos		Menu Inicial 	Finalizar 	
${DUDA_TEXT_VIEW_VER_EXTRATO}         xpath=//android.widget.TextView[@text="Ver extrato"]
${DUDA_BTN_CONTA_CORRENTE}            xpath=//android.widget.Button[@content-desc="Conta Corrente"]
${DUDA_BTN_CARTOES}                   xpath=//android.widget.Button[@content-desc="Cartões"]
${DUDA_BTN_INVESTIMENTOS}             xpath=//android.widget.Button[@content-desc="Investimentos"]
${DUDA_BTN_CASHBACK}                  xpath=//android.widget.Button[@content-desc="Cashback"]
${DUDA_BTN_POUPA_PRA_MIM}             xpath=//android.widget.Button[@content-desc="Poupa Pra Mim"]
${DUDA_LOGADA_FAQ_DICAS_SEGURANCA}    xpath=//android.widget.TextView[@text='Preserve em sigilo seus dados pessoais, especialmente o número de seu benefício ou matrícula funcional, mesmo que para amigos e parentes. Algumas dicas para a sua segurança:E-mails Falsos - Lembramos que o Banco Bmg não encaminha e-mails com links, não envia em seus e-mails arquivos anexos, não solicita informações cadastrais e não informa sobre créditos aprovados.Não transmita dados do seu cartão e/ou senhas por e-mail.Não pague qualquer valor que lhe seja condicionado para realização da operação, como, por exemplo, taxa de serviço ou comissão.Em caso de dúvida, por favor entre em contato conosco através do email abuse@Bancobmg.com.br.']
${DUDA_LOGADA_TXT_WHATSAPP}           xpath=//android.widget.TextView[contains(@text, 'Agora irei te direcionar para o nosso chat via WhatsApp!')]
${DUDA_BTN_MASTERCARD_COMO_FUNCIONA}    xpath=//android.widget.TextView[@text='Como funciona?']
${DUDA_BTN_MASTERCARD_QUERO_PARTIC}   xpath=//android.widget.TextView[@text='Quero participar']
${DUDA_BTN_MASTERCARD_SABER_MAIS}       xpath=//android.widget.TextView[@text='Saber mais sobre o cartão']
${DUDA_BTN_MASTERCARD_CONHECER_PARC}    xpath=//android.widget.TextView[@text='Conhecer parceiros']
${DUDA_TXT_FAQ_MASTERCARD}              id=${prefixo_qa}/texto_text_view
${DUDA_TXT_FAQ_SEM_CARTAO}              id=${prefixo_qa}/texto_text_view
${DUDA_TXT_FAQ_MELHOR_DIA_SEM_CART}     xpath=//android.widget.TextView[@text='Não encontrei cartões vinculados à sua conta.']
${DUDA_TXT_FAQ_MELHOR_DIA_COMPRAS}      xpath=//android.widget.TextView[@text='Dá só uma olhada nos melhores dias para você realizar suas compras:']
${DUDA_TXT_SALDO_CONTA_CORRENTE}        xpath=//android.widget.TextView[@text='Seu saldo em conta corrente atual é: R$ 0,00']
${DUDA_TXT_EXTRATO_CARTAO}              xpath=//android.widget.TextView[@text='Não existem transações na fatura em aberto atualmente.']
${DUDA_TXT_INVESTIMENTOS}               xpath=//android.widget.TextView[@text='Quero investir']

*** Keywords ***
Pesquisar na Duda
    [Arguments]         ${pesquisar}
    Sleep               time_=30 seconds
    Swipe para baixo
    Log                 swipe para baixo
    Sleep               time_=15 seconds
    Log                 Sleep 15s
    Digitar na Duda     ${pesquisar}

Pesquisar na Duda com menor intervalo
    [Arguments]         ${pesquisar}
    Sleep               time_=10 seconds
    Swipe para baixo
    Log                 swipe para baixo
    Sleep               time_=2 seconds
    Log                 Sleep 2s
    Digitar na Duda     ${pesquisar}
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
    Verificar se elemento está visível com tempo de espera              ${DUDA_INPUT_TEXT}      30s
    Input Text                                 ${DUDA_INPUT_TEXT}    	    ${pesquisa_duda}
    Verificar se elemento está visível    ${DUDA_BTN_ENVIAR_MENSAGEM}
    Click Element                              ${DUDA_BTN_ENVIAR_MENSAGEM}
 
Validar acesso a tela
    [Arguments]                       ${tela}
    Wait Until Page Contains          ${tela}            ${TIMEOUT}

 Clicar na opcao de pix   
   [Arguments]     ${opcao}
   ${botao_opcao}    Set Variable     xpath=//android.widget.Button[@text="${opcao}"]
   Clicar no elemento                 ${botao_opcao}

Clicar na opcao finalizar
    Wait Until Element Is Visible              ${DUDA_OPCAO_FINALIZAR}    ${TIMEOUT}          
    Click Element                              ${DUDA_OPCAO_FINALIZAR}

Clicar na opcao Outros investimentos
    Verificar se elemento está visível com tempo de espera    ${DUDA_BTN_OUTROS_INVESTIMENTOS}    30s
    Sleep    1
    Clicar no botao                              ${DUDA_BTN_OUTROS_INVESTIMENTOS}

Clicar na opcao voltar ao menu principal
    Verificar se elemento está visível com tempo de espera    ${DUDA_BTN_VOLTAR_AO_MENU_PRINCIPAL}    30s
    Clicar no botao                              ${DUDA_BTN_VOLTAR_AO_MENU_PRINCIPAL}

Clicar na opcao da promoção sextou times 
   [Arguments]     ${opcao}
   ${botao_opcao}    Set Variable     xpath=//android.widget.Button[@text="${opcao}"]    
   Sleep   2
   Clicar no elemento                 ${botao_opcao}

Swipe para encontrar elemento
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS}' == '${true}'
                Click Element    ${elemento}
                Exit For Loop
            ELSE
                Do Swipe By Percent     ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
    Run Keyword If    ${INDEX}>=15    Fail    Elemento Não encontrado: ${elemento}

Validar se os botões do menu estão visiveis
    Verificar se elemento está visível        ${DUDA_BTN_OPCAO_MINHA_CONTA}
    Page Should Contain Element          ${DUDA_BTN_OPCAO_MINHA_CONTA}
    Page Should Contain Element          ${DUDA_BTN_OPCAO_PIX}
    Page Should Contain Element          ${DUDA_BTN_OPCAO_INVESTIR}
    Page Should Contain Element          ${DUDA_BTN_OPCAO_CANCELAMENTOS}

Aceitar operação
    Wait Until Element Is Visible      ${DUDA_BTN_LOJA_VIRTUAL}
    Click Element                      ${DUDA_BTN_LOJA_VIRTUAL}

Recusar operação
    Wait Until Element Is Visible      ${DUDA_BTN_AGORA_NAO}
    Click Element                      ${DUDA_BTN_AGORA_NAO}
  
Validar lista de opções 
   [Arguments]                   @{opcoes}
   FOR    ${texto}    IN         @{opcoes}
   Validar mensagem         ${texto}
   END

Swipe para encontrar elemento com sleep no click
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    11
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}    5s
            IF    '${STATUS}' == '${true}'
                Clicar no botao com sleep    ${elemento}    5s
                Exit For Loop
            ELSE
                Do Swipe By Percent     ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
    Run Keyword If    ${INDEX}>=10    Fail    Elemento Não encontrado: ${elemento}

Pesquisar na Duda Comprovantes
    [Arguments]         ${pesquisar}
    Sleep               time_=10 seconds
    Log                 Sleep 10s
    Digitar na Duda     ${pesquisar}
*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***

####DADO
Dado que esteja logado com usuário que não possua valor em saldo da conta
   [Arguments]                              ${cpf}      ${senha} 	${saldo}
   Fazer login e ir para a home             ${cpf}      ${senha}
   Clicar no elemento 			              ${SALDO_CONTA_HOME_TEXT_VIEW_TOQUE_PARA_MOSTRAR} 
   Então devo visualizar a mensagem	        ${saldo}

Dado que esteja logado na conta de um usuário
   [Arguments]                              ${cpf}      ${senha}
   Fazer login e ir para a home             ${cpf}      ${senha}

Dado que eu realizei uma recarga
    [Arguments]                                            ${cpf}    ${senha}    ${operadora}    ${celular}    
    Dado que esteja logado na conta de um usuário          ${cpf}           ${senha}
    Quando acesso o fluxo da recarga de celular
    E sigo o fluxo de conclusão da recarga com sucesso     ${operadora}        ${celular}

####QUANDO
Quando acesso o fluxo da recarga de celular 
   Clicar no botao                         ${RECARGA_CELULAR_BTN_HOME} 
   Clicar no botao			                ${RECARGA_CELULAR_BTN_PROXIMO_BANNER}
   Clicar no botao			                ${RECARGA_CELULAR_TEXT_VIEW_PULAR}

Quando clico no botão 'Recarregar celular', da home Minha conta 
   Clicar no elemento 			             ${SALDO_CONTA_HOME_TEXT_VIEW_TOQUE_PARA_MOSTRAR} 
   Clicar no botao                         ${RECARGA_CELULAR_BTN_HOME}    
   Clicar no botao			                ${RECARGA_CELULAR_BTN_PROXIMO_BANNER}
   Clicar no botao			                ${RECARGA_CELULAR_TEXT_VIEW_PULAR}

Quando seleciono uma operadora
   [Arguments]			                        ${operadora}		
   ${operadora}              Set Variable        xpath=//android.widget.TextView[@text='${operadora}']
   Swipe Up to element                       ${operadora}        
   Clicar no botao                           ${operadora}
 
Quando clico no botão de agenda de contatos 
   Clicar no botao                                 ${RECARGA_CELULAR_BTN_AGENDA_CONTATOS}      
 

Quando clico no botão '${texto}' 
   ${texto}              Set Variable        xpath=//android.widget.TextView[@text='${texto}']
   Swipe Up to element                       ${texto}        
   Clicar no botao                           ${texto}
    
Quando clico no botão "Nova recarga"
    Clicar no botao    ${RECARGA_CELULAR_BTN_NOVA_RECARGA}

Quando realizo uma nova recarga usando os mesmos dados
    [Arguments]                                ${operadora}    ${telefone}
    Quando clico no botão "Nova recarga" 
    E seleciono uma operadora                  ${operadora}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    Inserir texto                              ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
    Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
    Clicar no botao                            ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
    Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
    Clicar no botao                            ${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}
    Adicionar senha Token

####E
E seleciono uma operadora
   [Arguments]			                        ${operadora}		
   ${operadora}              Set Variable        xpath=//android.widget.TextView[@text='${operadora}']
   Swipe Up to element                       ${operadora}        
   Clicar no botao                           ${operadora}

E seleciono um número da agenda do dispositivo 
     Clicar no botao             ${RECARGA_CELULAR_NUMERO_CONTATO}
 
E clico no botao 
   [Arguments]                           ${text}
   ${botao}              Set Variable        xpath=//android.widget.TextView[@text='${text}']
   Clicar no botao    ${botao}

E clico na opção ‘Recarregar celular‘
   Clicar no botao			             ${RECARGA_CELULAR_BTN_MENU_LATERAL_RECARGA}

E clico no campo "Toque para mostrar saldo"
    Clicar no elemento                      ${RECARGA_CELULAR_BTN_TOQUE_PARA_MOSTRAR} 

E sigo o fluxo de conclusão da recarga 
    [Arguments]                    ${operadora}    ${telefone}
    E seleciono uma operadora      ${operadora}
    Inserir texto                  ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
    Clicar no botao                ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
    Clicar no botao                ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
    Clicar no botao                ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
    Clicar no botao                ${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}
    Token SMS Recarga

E sigo o fluxo de conclusão da recarga com sucesso 
    [Arguments]                            ${operadora}    ${telefone}
    E seleciono uma operadora              ${operadora}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    Inserir texto                          ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
    Clicar no botao                        ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
    Clicar no botao                        ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
    Clicar no botao                        ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
    Clicar no botao                        ${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}
    Token SMS Recarga
    Verificar se elemento está visível com tempo de espera      ${RECARGA_CELULAR_TXT_CONCLUSAO_RECARGA}    120s

E clico em editar o número do celular para recarga
    [Arguments]                               ${operadora}    ${telefone}    ${telefone2}
   E seleciono uma operadora                  ${operadora}
   Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
   Inserir texto                              ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
   Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
   Clicar no botao                            ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
   Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
   Clicar no botao                            ${RECARGA_CELULAR_BTN_EDITAR_CELULAR}
   clicar no botao                            ${RECARGA_CELULAR_CAMPO_TELEFONE}
   Clear Text                                 ${RECARGA_CELULAR_CAMPO_TELEFONE}
   Inserir texto                              ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone2}
   Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
   Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
   Clicar no botao                            ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
   Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}

E clico em editar o valor para recarga
   [Arguments]                                ${operadora}    ${telefone}   ${valor}
   E seleciono uma operadora                  ${operadora}
   Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
   Inserir texto                              ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
   Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
   Clicar no botao                            ${RECARGA_CELULAR_BTN_VALOR_RECARGA}                  
   Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}      
   Clicar no botao                            ${RECARGA_CELULAR_BTN_EDITAR_VALOR}
   clicar no botao                            ${RECARGA_CELULAR_BTN_EDITAR_CAMPO_VALOR}
   Clear Text                                 ${RECARGA_CELULAR_BTN_EDITAR_CAMPO_VALOR}
   clicar no botao                            ${RECARGA_CELULAR_BTN_VALOR_7}           
   Clicar no botao                            ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}

E sigo para conclusão da recarga com sucesso 
    Clicar no botao                        ${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}
    Token SMS Recarga
    Verificar se elemento está visível com tempo de espera      ${RECARGA_CELULAR_TXT_CONCLUSAO_RECARGA}    120s

E clico no botão ‘Consultar extrato’ 
   Clicar no botao	  ${RECARGA_CELULAR_BTN_CONSULTAR_EXTRATO}

E sigo o fluxo de conclusão da recarga alterando a operadora 
   [Arguments]                            		   ${operadora}    ${telefone}	 ${operadora_alterada}
   E seleciono uma operadora              		   ${operadora}
   Inserir texto                          		   ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
   Clicar no botao                        		   ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
   Clicar no botao                        		   ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
   Clicar no botao               			         ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
   Alterar campo operadora na tela de revisão		${operadora_alterada}	
   Clicar no botao                        		   ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
   Clicar no botao                        		   ${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}
   Token SMS Recarga

E sigo o fluxo de conclusão da recarga para valor inválido 
    [Arguments]                    ${operadora}    ${telefone}
    E seleciono uma operadora      ${operadora}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    Inserir texto                  ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
    Clicar no botao                ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
    Clicar no botao                ${RECARGA_CELULAR_BTN_VALOR_300}
    Clicar no botao                ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
    Clicar no botao                ${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}
    Click Element                              ${PIX_LBL_SENHA}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    Adicionar senha Token

E sigo o fluxo de recarga passando senha inválida
   [Arguments]                            ${operadora}    ${telefone}
   E seleciono uma operadora              ${operadora}
   Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
   Inserir texto                          ${RECARGA_CELULAR_CAMPO_TELEFONE}      ${telefone}
   Clicar no botao                        ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
   Clicar no botao                        ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
   Clicar no botao                        ${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}
   Clicar no botao                        ${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}
   Verificar se elemento está visível     ${HOME_TXT_DIGITE_A_SENHA}
   Clicar no botao    ${HOME_LAYOUT_INSERIR_SENHA}
   Input Text Into Current Element    111111
   Seguir para o token
   Inserir token SMS    4
   Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
   Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
   Verificar se elemento está visível     ${HOME_TXT_DIGITE_A_SENHA}
   Clicar no botao    ${HOME_LAYOUT_INSERIR_SENHA}
   Input Text Into Current Element    111111

E sigo o fluxo de recarga de celular com sucesso
   Quando acesso o fluxo da recarga de celular
   E sigo o fluxo de conclusão da recarga com sucesso                    ${recarga_celular.operadora}    ${recarga_celular.numero_celular}
   Quando clico no botão 'Minha conta'  

####ENTAO
Então vejo, abaixo do campo de número de celular a mensagem ‘Saldo insuficiente’
   [Arguments] 			                     ${tela}	    ${mensagem}	
   Validar acesso a tela                     ${tela}	
   Validar mensagem                          ${mensagem} 

Então sou direcionado para o fluxo de recarga de celular
   [Arguments]                                 ${mensagem}
   Então devo visualizar a mensagem	           ${mensagem}


Então sou direcionado para a tela de número de celular 
   Sleep     2
   Verificar se elemento está visível              ${RECARGA_CELULAR_CAMPO_TELEFONE} 

Então realizo a importação do número da agenda para a tela de número para recarga 
   Wait Until Element Is Visible                   ${RECARGA_CELULAR_CAMPO_TELEFONE}
   ${telefone}=         Get text                   ${RECARGA_CELULAR_CAMPO_TELEFONE}
   Should Not Be Empty      ${telefone}
   Log     telefone: ${telefone}  
  
Então acesso fluxo do Walkthrough de recarga de celular
   [Arguments]		                          ${mensagem}	
   Validar mensagem                         ${mensagem}


Então vejo, na tela de recarga processada com sucesso, que a recarga foi realizada para o novo número informado
   [Arguments]                     ${celular}
    Page Should Contain Text       ${celular}

Então sou direcionado para a home 'Minha conta' do app 
    Verificar se elemento está visível           ${HOME_SALDO_CONTA}

Então sou direcionado para o início do fluxo de recarga de celular
    Clicar no botao    ${RECARGA_CELULAR_MODAL_RECARGA}

Então vejo a tela de conclusão da recarga com sucesso 
   Verificar se elemento está visível com tempo de espera      ${RECARGA_CELULAR_TXT_CONCLUSAO_RECARGA}    120s

Então vejo, no comprovante, que a recarga foi realizada com o novo valor de recarga selecionado
   [Arguments]                          ${valor}
   ${valor}              Set Variable        xpath=//android.widget.TextView[contains(@text, '${valor}')]
   Verificar se elemento está visível        ${valor}        

Então vejo a mensagem 'Senha inválida. Tente novamente.'
    Verificar se o texto está visível      Senha inválida. Tente novamente.
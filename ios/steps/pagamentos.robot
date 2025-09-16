*** Settings ***
Resource    ../resources/base.robot
 
*** Keywords ***
###DADO
Dado que estou na home do aplicativo após gerar boleto de pagamento em dia
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${data}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS   ${cpf}    ${senha}

Dado que estou na home com um agendamento na conta
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${data}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Swipe para encontrar elemento    50     70     50    10    1000   ${BOLETO_CBK_AGENDA_DATA_ESPECIFICA}
    Swipe para encontrar elemento    50     70     50    10    1000    ${BTN_CONTINUAR}
    Swipe para encontrar elemento    50     70     50    10    1000    ${PAGAMENTO_BTN_CONFIRMA_AGENDAMENTO}
    E informo uma senha correta
    Clicar no botao    ${PAGAMENTO_BTN_VOLTAR}

Dado que estou na home com um agendamento na conta consumo
    [Arguments]    ${cpf}    ${senha}    ${linha_digitavel}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar pagar conta com código de barras
    Inserir código de barras e continuar    ${linha_digitavel}
    ${elemento}=    ELEMENT_BY_TEXT_AND_PRECEDING_SIBLING_BY_NAME    No vencimento    ckb__hoje
    Swipe para encontrar elemento    50     70     50    10    1000   ${elemento}
    Swipe para encontrar elemento    50     70     50    10    1000    ${BTN_CONTINUAR}
    Swipe para encontrar elemento    50     70     50    10    1000    ${PAGAMENTO_BTN_CONFIRMA_AGENDAMENTO}
    E informo uma senha correta
    Clicar no botao    ${PAGAMENTO_BTN_VOLTAR}

Dado que estou na home do aplicativo após gerar boleto de pagamento em dia para o proximo final de semana
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${next_weekday}=    Pegar próximo final de semana
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${next_weekday}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS   ${cpf}    ${senha}

Dado que estou na home do aplicativo após gerar boleto de pagamento de R$650,00 token cvv
    [Arguments]    ${cpf}    ${senha}    ${cvv}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${data_vencimento}=    Pegar próximo dia útil
    ${valor}=    Set Variable    ${seguranca.valor_650}
    Gerar fatura de cartão pela API    ${valor}    ${data_vencimento}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token CVV    ${cpf}    ${senha}    ${cvv}

###QUANDO
Quando realizo um pagamento em dia
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Confirmar pagamento
    Validar mensagem de conta em dia paga com sucesso

Quando realizo a tentativa de realizar o pagamento de um boleto
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}

Quando realizo a tentativa de realizar o pagamento de um boleto vencido
    Acessar pagar conta com código de barras
    Inserir código de barras e continuar    ${pagamentos.boleto_vencido}

Quando o cliente tenta finalizar o fluxo de pagamento sem validar o 3º fator
    Realizar pagamento    Hoje
    Clicar no botão até ele não estar mais visível    ${PAGAMENTO_BTN_ENVIAR}

Quando o cliente tenta finalizar o fluxo de pagamento informando senha "${tipo_senha}"
    [Arguments]    ${pagar_quando}=Hoje
    IF    '${tipo_senha}' == 'invalida'
        Realizar pagamento    ${pagar_quando}
        Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha_errada}
    ELSE
        Realizar pagamento    ${pagar_quando}
        Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}
    END


Quando acesso o menu Ver agendamentos
    Clicar no botao    ${MENU_BTN_PAGAR}
    Swipe para encontrar elemento     50     70     50    10    1000    ${PAGAMENTO_BTN_AGENDAMENTOS}
    
Quando realizo um agendamento em uma data de final de semana ou feriado
   Acessar pagar conta com código de barras
   ${response_json}=      Set Variable  ${response.json()}
   ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
   Inserir código de barras e continuar    ${linha_digitavel}
   Swipe para encontrar elemento    50     50     50    10  1000     ${BOLETO_CBK_AGENDA_DATA_ESPECIFICA}	
   Swipe para encontrar elemento    50     50     50    10  1000     ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}

Quando seleciono a opção “Agendar data especifica”
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Agendar pagamento     Agendar

Quando seleciono a opção “Agendar data especifica” conta consumo
    Acessar pagar conta com código de barras
    Inserir código de barras e continuar    ${pagamentos.conta_consumo}
    Agendar pagamento    Agendar

 Quando sigo o fluxo de pagamento conta consumo até a tela de confirmação
    Acessar pagar conta com código de barras
    Inserir código de barras e continuar    ${pagamentos.conta_consumo}
    Verificar se elemento está visível      ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50     50     50    10    500    ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}

Quando finalizo o fluxo de pagamentos validando o 3º fator
    Realizar pagamento    Hoje
    Validar 3º fator com sucesso

###ENTAO
Então devo visualizar o comprovante e as informações do comprovante
    Pegar horário da Transferência
    Voltar para home após concluir pagamento
    Clicar no botao    ${HOME_BTN_VER_EXTRATO}
    ${valor_final}          Set Variable    //XCUIElementTypeStaticText[contains(@name,"${valor}")]
    ${hora_transf_final}    Set Variable    //XCUIElementTypeStaticText[contains(@name,"${hora_transf}")]
    Verificar se elemento está visível    ${PAGAMENTOS_LABEL_PAG_EXTRATO}
    Page Should Contain Element    ${hora_transf_final}
    Page Should Contain Element    ${valor_final}

Então devo visualizar o informativo do Saldo insuficiente
    Wait Until Page Contains    ${pagamentos.mensagem.saldo_insuficiente}

Então deve visualizar a mensagem "Recebimento não permitido. Data limite para o pagamento foi ultrapassada!"
    Wait Until Page Contains    ${pagamentos.mensagem.boleto_vencido}

Então deve exibir a opção "Compartilhar Comprovante"
    Clicar no botao    ${PAGAMENTOS_BTN_VER_COMPROVANTE}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_TITULO_COMPROVANTE}
    Swipe para validar elemento    50    80    50    20    500    ${DUDA_BTN_COMPARTILHAR_COMPROVANTE}

Então recebe mensagem de senha invalida
    Verificar se elemento está visível   ${PAGAMENTO_TXT_SENHA_INVALIDA} 

Então deve ser possível cancelar o agendamento realizado
    Swipe para encontrar elemento     50     70     50    10    1000    ${PAGAMENTO_BTN_AGENDADO}
    Swipe para encontrar elemento     50     70     50    10    1000    ${PAGAMENTO_BTN_CANCELAR_AGENDAMENTO}
    E informo uma senha correta
    Verificar se elemento está visível    ${PAGAMENTO_TXT_CONFIRMACAO_CANCELAMENTO}
    
Então deve visualizar “A data escolhida para o pagamento é final de semana ou feriado”
   Validar mensagem            ${pagamentos.mensagem.data_agendamento_nao_util} 

Então realizo o pagamento na data específica validando as informações no boleto
    Inserir senha eletrônica
    Verificar se o texto está visível    ${pagamentos.mensagem.boleto_agendado}
    Verificar se o texto está visível    ${pagamentos.mensagem.detalhes_pagou}

Então o campo de desconto deve estar oculto
    Verificar se elemento está visível    ${PAGAMENTO_TXT_CONFIRME_OS_DADOS}
    Page Should Not Contain Text    Desconto

Então devo concluir o pagamento com sucesso
    Validar mensagem de conta em dia paga com sucesso


#### GERAL ####

Realizar pagamento
    [Documentation]    Realizar pagamento por opcao de agendamento | @param: texto | @EX: Agendar    Hoje
    [Arguments]    ${pagar_quando}
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    IF   '${pagar_quando}' == 'Hoje'
        Agendar pagamento    ${pagar_quando}
    ELSE IF   '${pagar_quando}' == 'Agendar'
        Agendar pagamento    ${pagar_quando}
    END
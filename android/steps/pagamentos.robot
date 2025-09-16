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
    Validar que estou logado

Dado que estou na home do aplicativo após gerar boleto de pagamento com vencimento futuro
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${next_weekday}=    Pegar próximo dia útil
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${next_weekday}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS resumido   ${cpf}    ${senha}
    Validar que estou logado

Dado que estou na home do aplicativo após gerar boleto de pagamento em dia para o proximo final de semana  
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${next_weekday}=    Pegar próximo final de semana
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${next_weekday}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS resumido   ${cpf}    ${senha}
    Validar que estou logado

Dado que o cliente realizou um agendamento de conta pagamento
    [Arguments]        ${cpf}        ${senha}
    Dado que estou na home do aplicativo após gerar boleto de pagamento com vencimento futuro        ${cpf}        ${senha}
    Quando realizo um agendamento de pagamento


###QUANDO
Quando realizo um pagamento em dia
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Confirmar pagamento
    Digitar a senha    ${pagamentos.senha}
    Validar mensagem de conta em dia paga com sucesso

Quando realizo um agendamento de pagamento
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Agendar pagamento
    Digitar a senha    ${pagamentos.senha}
    Validar mensagem de conta agendada com sucesso

Quando realizo a tentativa de realizar o pagamento de um boleto
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}

Quando realizo a tentativa de realizar o pagamento de um boleto vencido
    Acessar pagar conta com código de barras
    Inserir código de barras e continuar    ${pagamentos.boleto_vencido}

Quando realizo um agendamento em uma data de final de semana ou feriado
   Acessar pagar conta com código de barras
   ${response_json}=      Set Variable  ${response.json()}
   ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
   Inserir código de barras e continuar    ${linha_digitavel}
   Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
   Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_RDBTN_NO_VENCIMENTO}	
   Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}

Quando seleciono a opção “Agendar data especifica”
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Agendar pagamento próximo dia útil

Quando acesso o menu Ver agendamentos
    Swipe para baixo
    Clicar no botao                     ${PAGAMENTOS_MINHA_CONTA}
    Verificar se elemento está visível com tempo de espera       ${MENU_ICONE_TELA_INICAL_HAMBURGUER}        60S
    Clicar no botao     ${MENU_ICONE_TELA_INICAL_HAMBURGUER}
    Verificar se elemento está visível    ${MENU_BTN_ACESSO_RAPIDO}
    Swipe para baixo
    Verificar se elemento está visível        ${MENU_BTN_MINHA_CONTA}
    Clicar no botao    ${MENU_BTN_MINHA_CONTA}
    Clicar no botao                     ${PAGAMENTOS_BTN_VER_AGENDAMENTOS}

###ENTAO

Então devo visualizar o comprovante e as informações do comprovante
    Pegar horário da Transferência
    Clicar no botao    ${PAGAMENTOS_VER_MEU_EXTRATO}
    ${hora_transf}    Set Variable    //android.widget.TextView[@text='${hora_transf}']
    ${valor}          Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Verificar se elemento está visível    ${hora_transf}
    Verificar se elemento está visível    ${valor}

Então deve exibir a opção "Compartilhar Comprovante"
    Verificar se elemento está visível    ${PAGAMENTOS_BTN_COMPARTILHAR_COMPROVANTE}

Então devo visualizar o informativo do Saldo insuficiente
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para validar elemento    50    80    50    20    500    ${PAGAMENTOS_MSG_SEM_SALDO}

Então deve visualizar a mensagem "Infelizmente não podemos receber o pagamento pois o documento está vencido"
    Verificar se elemento está visível    ${PAGAMENTOS_MSG_ERRO}
    Page Should Contain Text    ${pagamentos.mensagem.erro_data_limite}

Então deve visualizar “A data escolhida para o pagamento é final de semana ou feriado”
    Verificar se o texto está visível    ${mensagem.data_final_semana}
    
Então realizo o pagamento na data específica validando as informações no boleto
    Inserir senha   ${pagamentos.senha}
    Validar mensagem de conta agendada com sucesso

Então deve ser possível cancelar o agendamento realizado
   Verificar se elemento está visível        ${PAGAMENTOS_TXT_PROCURAR_AGENDAMENTOS}
   ${boleto}=    Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
   Swipe para validar elemento    50    90    50    20    2000    ${boleto}
   Clicar no elemento    ${boleto}
   Clicar no elemento    ${PAGAMENTOS_BTN_CANCELAR_AGENDAMENTOS} 
   Digitar a senha       ${pagamentos.senha}
   Verificar se elemento está visível    ${PAGAMENTOS_TXT_AGENDAMENTO_CANCELADO} 

###E

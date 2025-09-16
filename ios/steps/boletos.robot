*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que estou na home do aplicativo após gerar boleto depósito em dia
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar boleto de depósito pela API    ${valor}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS   ${cpf}    ${senha}

Dado que estou na página Boletos DDA após gerar boleto em dia
    [Arguments]    ${cpf}    ${senha}
    valida o cpf    "${cpf}"
    ${cpf_formatado}=    Extrair Digitos Nao Numericos Do Cpf   "${cpf}"
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar boleto de depósito pela API    ${valor}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    Quando acesso a página de Boletos DDA

Dado que estou na página Home do APP após gerar boleto futuro com desconto
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${data_desconto}=      Pegar próximo dia útil
    ${data_vencimento}=    Pegar próximo segundo dia útil
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    2${valor}
    Gerar boleto de cobrança com desconto    ${cpf}    ${valor}    ${data}    ${data_desconto}    ${data_vencimento}    ${boletos.desconto_boleto}
    ${valor_desconto}=    Evaluate    ${valor} - ${boletos.desconto_boleto}
    ${valor_desconto}=    Convert To String    ${valor_desconto}
    ${valor_desconto}=    Replace String    ${valor_desconto}    search_for=.    replace_with=,
    ${valor}=             Replace String    ${valor}             search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Set Global Variable    ${valor_desconto}
    Logar no app validando Token SMS    ${cpf}    ${senha}

Dado que cliente acessa o menu lateral conta PJ
    [Arguments]      ${cpf}      ${senha}
    Logar no app selecionando conta PJ    ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral

Dado que estou na home do aplicativo conta PJ
    [Arguments]      ${cpf}      ${senha}
    Logar no app selecionando conta PJ    ${cpf}      ${senha}

Dado que estou na página home após gerar boleto futuro em dia
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${next_weekday}=    Pegar próximo dia útil
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${next_weekday}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS   ${cpf}    ${senha}

Dado que estou na página Boletos DDA após gerar boleto vencido
    [Arguments]    ${cpf}    ${senha}
    ${data_vencimento}=          Get Current Date    result_format=%Y-%m-%d    increment=-1 days
    ${data_emissao}=             Get Current Date    result_format=%Y-%m-%d    increment=-3 days
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    2${valor}
    Gerar fatura de cartão pela API    ${valor}    ${data_vencimento}    ${data_emissao}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Quando acesso a página de Boletos DDA

Dado que estou na home do aplicativo após gerar boleto com multa de 10%
    [Arguments]    ${cpf}    ${senha}
    ${data_vencimento}=          Get Current Date    result_format=%Y-%m-%d    increment=-1 days
    ${data_emissao}=             Get Current Date    result_format=%Y-%m-%d    increment=-3 days
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar boleto de cobrança com multa    ${cpf}    ${valor}    ${data_vencimento}   ${data_emissao}    10.00    Percentual
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Set Global Variable    ${linha_digitavel}
    ${valor_multa}=    Evaluate    ${valor} * 0.10
    ${valor_multa}=    Convert To String    ${valor_multa}
    ${valor_multa}=    Replace String    ${valor_multa}    search_for=.    replace_with=,
    ${valor_multa}=    Set Variable    ${valor_multa}[0:4]
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor_multa}
    Set Global Variable    ${valor}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Validar que estou logado

Dado que estou na tela Depósito via boleto bancário
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar menu lateral
    Swipe para encontrar elemento    30    70    30    20    500    ${HOME_BTN_FAZER_DEPOSITO}
    E clico no botão "Ok, entendi"

###QUANDO
Quando acesso a página de Boletos DDA
    Clicar no botao    ${HOME_BTN_MENU}
    Verificar se elemento está visível    ${HOME_BTN_ACESSO_RAPIDO}
    Clicar no botao    ${HOME_TEXTVIEW_PAGAR_CONTA}
    Clicar no botao    ${HOME_BTN_BOLETOS_DDA}
    Pular modal Boletos DDA

Quando o usuário informa o código de barra com erro de digitação
    Inserir texto      ${PAGAMENTOS_CAMPO_DIGITE_CODIGO}    ${boletos.codigo_barras_invalido}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

Quando insiro um código de barras válido
    [Arguments]  ${cpf}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=.##
    ${valor}=    Set Variable    0${valor}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Gerar boleto de depósito pela API    ${valor}    ${data}    ${cpf}
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['LinhaDigitavel']}
    Inserir texto      ${PAGAMENTOS_CAMPO_DIGITE_CODIGO}    ${linha_digitavel}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

Quando clico no botão Pagar
    Clicar no botao    ${MENU_BTN_PAGAR}

Quando realizo o fluxo de pagamento do boleto até a tela de senha
    ${boleto}=    Set Variable    xpath=//XCUIElementTypeStaticText[contains(@name,"${valor}")]
    Wait Until Element Is Visible    ${BOLETOS_BTN_A_VENCER}
    Swipe para encontrar elemento    50    70    50    30    500    ${boleto}
    Clicar no botão até ele não estar mais visível    ${BOLETO_CONFIRMAR_PAGAMENTO}

Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    ${boleto}=    Set Variable    xpath=//XCUIElementTypeStaticText[contains(@name,"${valor}")] 
    Clicar no elemento    ${boleto}
    Clicar no elemento    ${BOLETO_CONFIRMAR_PAGAMENTO}
    Digitar senha válida boletos

Quando realizo o fluxo de pagamento do boleto até a seleção de pagamento
    ${boleto}=    Set Variable    xpath=//XCUIElementTypeStaticText[contains(@name,"${valor}")] 
    Swipe para encontrar elemento    50    70    50    30    500    ${boleto}
    Clicar no elemento    ${BOLETO_CONFIRMAR_PAGAMENTO}
    Digitar senha válida boletos

Quando realizo o fluxo de pagamento do boleto vencido até a tela de senha
    ${boleto}=    Set Variable    xpath=//XCUIElementTypeStaticText[contains(@name,"${valor}")]
    Clicar no botao    ${BOLETO_BTN_BOLETOS_VENCIDOS}
    Swipe para encontrar elemento    50    70    50    30    500    ${boleto}
    Clicar no botão até ele não estar mais visível    ${BOLETO_CONFIRMAR_PAGAMENTO}

Quando realizo o fluxo de pagamento do boleto em atraso até a seleção de pagamento
    ${boleto}=    Set Variable    xpath=//XCUIElementTypeStaticText[contains(@name,"${valor}")]
    Clicar no botao       ${BOLETO_BTN_BOLETOS_VENCIDOS}
    Swipe para encontrar elemento    50    70    50    30    500    ${boleto}
    Clicar no elemento    ${BOLETO_CONFIRMAR_PAGAMENTO}
    Digitar senha válida boletos

Quando sigo o fluxo de pagamento até a tela Detalhes do Pagamento
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}

Quando sigo o fluxo de agendamento até a tela Detalhes do Pagamento
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_CBK_AGENDA_DATA_ESPECIFICA}
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}

Quando acesso a tela de pagar por código de barras pelo menu lateral
    Quando o cliente acessa o menu lateral
    E acessa “Pagar conta” com Código de barras

Quando insiro dados válidos do boleto depósito
    Inserir texto    ${PIX_INPUT_DESTIN}    ${boletos.valor_deposito}
    Clicar no botao    ${BOLETO_CAMPO_DATA_DEPOSITO}
    Clicar no botao    ${ONBOARDING_BTN_OK_TOKEN}

###E
E informo um codigo de barras com valor de desconto
    Inserir texto      ${PAGAMENTOS_CAMPO_DIGITE_CODIGO}    ${linha_digitavel}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    
E digito a senha errada
    Digitar a senha    @{caracteres_senha_errada}
    Clicar no botao                          ${BOLETO_BTN_CONFIRMAR_SENHA}

E clico no botão Pagar Conta no Menu Lateral
    Clicar no botao    ${HOME_TEXTVIEW_PAGAR_CONTA}

E acessa “Pagar conta” com Código de barras
    Clicar no botao    ${HOME_TEXTVIEW_PAGAR_CONTA}
    Clicar no botao    ${HOME_BTN_PAGAR_CONTA}
    Clicar no botao    ${PAGAMENTOS_BTN_CODIGO_BARRAS}
    Aceitar alertas se visivel na tela    Allow    Permitir    OK    Ok
    Clicar no botao    ${PAGAMENTOS_BTN_DIGITAR_CODIGO_BARRAS}

E acessa o menu lateral “Pagar”
    Clicar no botao    ${HOME_TEXTVIEW_PAGAR_CONTA}

E informo um codigo de barras com valor de multa
    Inserir texto      ${PAGAMENTOS_CAMPO_DIGITE_CODIGO}    ${linha_digitavel}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
E confirmo o pagamento do boleto
    Swipe para encontrar elemento    50     50     50    10  1000    ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}
    Swipe para encontrar elemento    50     50     50    10  1000    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    Inserir senha eletrônica
    Verificar se o texto está visível    ${boletos.mensagem.conta_paga_sucesso}

E o botão "Compartilhar comprovante" estará habilitado
    Swipe para baixo
    Swipe para baixo
    Element Should Be Enabled    ${DUDA_BTN_COMPARTILHAR_COMPROVANTE}

E visualizo as opções Copiar código de barras, Baixar boleto e Comprovante do boleto
    Verificar se elemento está visível    ${BOLETO_BTN_COPIAR_CODIGO}
    Verificar se elemento está visível    ${BOLETO_BTN_BAIXAR_BOLETO}
    Swipe para validar elemento    50    70    50    20    500    ${BOLETO_TXT_COMPROVANTE_BOLETO_DEPOSITO}

E seleciono a opção agendar data especifica
    Swipe para validar elemento    50     50     50    10  1000    ${BOLETO_CBK_AGENDA_DATA_ESPECIFICA}
    Repeat Keyword  2 times    Clicar no botao                     ${BOLETO_CBK_AGENDA_DATA_ESPECIFICA}

E acesso a opção "Pagar conta" do menu lateral
    Quando o cliente acessa o menu lateral
    E acessa “Pagar conta” com Código de barras

###ENTAO
Então sou direcionado a uma tela com todos os boletos cadastrados no meu CPF
    Verificar se elemento está visível    ${BOLETOS_LABEL_BOLETO_GERADO}

Então o app apresenta a mensagem de “Código de barras inválido”
    Wait Until Page Contains    ${boletos.mensagem.codigo_barras_invalido}
    
Então não visualizo o botão de “Boletos DDA” no menu lateral
    E clico no botão Pagar Conta no Menu Lateral
    Page Should Not Contain Element        ${HOME_BTN_BOLETOS_DDA}

Então não visualizo o botão de “Boletos DDA”
    Page Should Not Contain Element        ${HOME_BTN_BOLETOS_DDA}

Então não visualizo o botão de “Boletos DDA” na minha conta
    Page Should Not Contain Element           ${BOLETO_BTN_ACESSAR}
Então recebo um pop-up de senha inválida
    Verificar se o texto está visível    ${boletos.mensagem.senha_invalida}

Então não deve mostrar a opção de Fazer Depósito
    ${elemento}=    Run Keyword And Return Status    Page Should Not Contain Element    ${HOME_BTN_FAZER_DEPOSITO}
    WHILE    '${elemento}' == '${true}'    limit=10s    on_limit=pass    on_limit_message=Elemento não é exibido na página.
        Do Swipe By Percent     90      40      10      40
        ${elemento}=    Run Keyword And Return Status    Page Should Not Contain Element    ${HOME_BTN_FAZER_DEPOSITO}
    END
    Page Should Not Contain Element    ${HOME_BTN_FAZER_DEPOSITO}

Então visualizo que foi feito o pagamento
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_PAGO_SUCESSO}    60s

Então sou direcionado a uma tela de saldo insuficiente
    Verificar se elemento está visível    ${BOLETO_MSG_SALDO_INSUFICIENTE}

Entao devo ser direcionado a um menu com várias opções de pagamentos
    [Arguments]                          @{opcoes}  
    Validar lista de opções              @{opcoes}

Então deve mostrar a tela de detalhes com o valor total com o desconto aplicado
    ${valor_final}=    Set Variable    xpath=//XCUIElementTypeStaticText[contains(@value,"${valor_desconto}")]
    Swipe para validar elemento    50    70    50    20    500    ${valor_final}

Então visualizo nos seus detalhes o resumo da conta e o valor da multa
    ${valor_multa}=    Set Variable    //XCUIElementTypeTextField[contains(@value,'${valor_multa}')]
    Wait Until Element Is Visible    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para validar elemento    50    70    50    20    500    ${valor_multa}
    
Então visualizo o comprovante de pagamento
    Clicar no botao    ${PAGAMENTOS_BTN_VER_COMPROVANTE}

Então consigo gerar meu boleto depósito com sucesso
    Clicar no botao    ${BOLETO_BTN_GERAR_BOLETO_DEPOSITO}
    Verificar se elemento está visível    ${BOLETO_TXT_BOLETO_GERADO_SUCESSO}

Então deve mostrar a tela efetivação
    Swipe para encontrar elemento    50     50     50    10  1000    ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}
    Swipe para encontrar elemento    50     50     50    10  1000     ${BOLETO_BTN_CONFIRMAR_AGENDAMENTO}
    Inserir senha eletrônica

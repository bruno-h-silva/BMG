*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***

###DADO
Dado que estou na home do aplicativo conta PJ
    [Arguments]      ${cpf}      ${senha}
    escolher conta e logar    ${cpf}      ${senha}    ${BOLETO_SELECT_BMG_EMPRESAS}
    Validar que estou logado

 Dado que estou na tela Depósito via boleto bancário
    [Arguments]                              ${cpf}      ${senha}
    Dado que cliente acessa o menu lateral após validar Token resumido             ${cpf}      ${senha}
    Quando o cliente clica no Trazer dinheiro
    Clicar no botao    ${ACESSO_BTN_BOLETOS} 
    Clicar no botao    ${BOLETO_BTN_OK}

Dado que cliente acessa o menu lateral conta PJ
    [Arguments]      ${cpf}      ${senha}
    Dado que estou na home do aplicativo conta PJ    ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral

Dado que estou logado na home conta PJ
    Dado que estou na home do aplicativo conta PJ    ${boletos.cpf_pj}    ${boletos.senha}
    Dado que estou na home do aplicativo conta PJ    ${boletos.cpf_ct010}    ${boletos.senha}

Dado que estou na página Boletos DDA após gerar boleto em dia
    [Arguments]    ${cpf}    ${senha}
    valida o cpf    "${cpf}"
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar boleto de depósito pela API    ${valor}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS resumido    ${cpf}    ${senha}
    Clicar no botao    ${MEUS_BOLETOS_HOME}
    Swipe para encontrar elemento            50    50    50      10     2000	     ${BOLETO_BTN_VER_MEUS_BOLETOS}
    Sleep    5s
    Verificar se elemento está visível    ${BOLETO_BTN_A_VENCER}
 
Dado que estou na tela Depósito via boleto bancário após gerar dois boletos em um dia
    [Arguments]    ${cpf}    ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha}
    Swipe para encontrar elemento            90    40    10      40     100	     ${HOME_BTN_FAZER_DEPOSITO}
    Gerar dois boletos depósitos via app

Dado que estou na home do aplicativo após gerar boleto de pagamento
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${next_weekday}=    Pegar próximo dia útil
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${next_weekday}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Fazer login e ir para a home   ${cpf}    ${senha}
    Validar que estou logado

Dado que estou na home do aplicativo após gerar boleto de pagamento de dois dias uteis
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${next_weekday}=    Pegar próximo dois dias uteis
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar fatura de cartão pela API    ${valor}    ${next_weekday}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Fazer login e ir para a home   ${cpf}    ${senha}
    Validar que estou logado

Dado que estou na página Boletos DDA após gerar boleto futuro em dia
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Pegar próximo dia útil
    ${valor}=    Numerify    text=%#.##
    Gerar boleto de depósito pela API    ${valor}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    Clicar no botao    ${MEUS_BOLETOS_HOME}
    Swipe para encontrar elemento            50    50    50      10     2000	     ${BOLETO_BTN_VER_MEUS_BOLETOS}
    Verificar se elemento está visível    ${BOLETO_BTN_A_VENCER}

Dado que estou na página Boletos DDA após gerar boleto vencido
    [Arguments]    ${cpf}    ${senha}
    ${data_vencimento}=          Get Current Date    result_format=%Y-%m-%d    increment=-1 days
    ${data_emissao}=             Get Current Date    result_format=%Y-%m-%d    increment=-3 days
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    2${valor}
    Gerar fatura de cartão pela API    ${valor}    ${data_vencimento}    ${data_emissao}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    Clicar no botao    ${MEUS_BOLETOS_HOME}
    Swipe para encontrar elemento            50    50    50      10     2000	     ${BOLETO_BTN_VER_MEUS_BOLETOS}
    Verificar se elemento está visível    ${BOLETO_BANNER_HOME_DDA}
    Verificar se elemento está visível com tempo de espera    ${BOLETO_BANNER_HOME_DDA}     60s

Dado que estou na home do aplicativo após gerar boleto em dia
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=#.##
    ${valor}=    Set Variable    1${valor}
    Gerar boleto de depósito pela API    ${valor}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Fazer login e ir para a home   ${cpf}    ${senha}
    Validar que estou logado

Dado que possuo um boleto agendado
    Dado que estou na página Boletos DDA após gerar boleto futuro em dia    ${boletos.cpf_CT016}    ${boletos.senha}
    Quando realizo o fluxo de agendamento do pagamento do boleto
    Então visualizo que foi agendado o pagamento
    Clicar no botao    ${BOLETO_BTN_VOLTAR_AGENDADO}

Dado que estou na home do aplicativo após gerar boleto com multa de 10%
    [Arguments]    ${cpf}    ${senha}
    ${linha_digitavel}=    Set Variable      31890.00502 05070.102008 07872.598763 4 96110000001151
    ${valor_multa}=    Set Variable    1,15
    ${valor}=   Set Variable    11,5
    ${data_vencimento}=          Get Current Date    result_format=%Y-%m-%d    increment=4 days
    ${data_emissao}=             Get Current Date    result_format=%Y-%m-%d    increment=3 days
    ${valor_multa}=    Set Variable    20
    ${porcentagemvalor_multa}=      Set Variable    Isento
    ${tipo_multa}=  Set Variable    Isenta
    Gerar boleto de cobrança com multa  ${cpf}    ${valor_multa}    ${data_vencimento}    ${data_emissao}    ${porcentagemvalor_multa}    ${tipo_multa}
    #${linha_digitavel}=    Set Variable      31890.00502 05070.102008 07872.598763 4 96110000001151

    #${valor}=   Set Variable    11,5
    Set Global Variable    ${linha_digitavel}
    Set Global Variable    ${valor_multa}
    Set Global Variable    ${valor}
    #Set Global Variable    ${valor_multa}
    #Set Global Variable    ${valor}
    Logar no app validando Token SMS resumido    ${cpf}    ${senha}

Dado que estou na página Home do APP após gerar boleto futuro com desconto
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${data_desconto}=      Pegar próximo dia útil
    ${data_vencimento}=    Pegar próximo dois dias uteis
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

###QUANDO
Quando clico no botão Pagar
    Clicar no botao    ${HOME_BTN_PAGAR}
    Sleep    5s

Quando seleciono a opção agendar data especifica
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Agendar pagamento próximo dia útil

Quando seleciono a opção agendar data especifica com dois dias uteis
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Agendar pagamento próximo dois dias uteis


Quando clico no botão Pagar no Menu Lateral
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Clicar no botao    ${MENU_LATERAL_BTN_PAGAR}

Quando realizo o fluxo de desativação do DDA com sucesso
    Verificar se elemento está visível    ${HOME_BTN_MENU} 
    Clicar no botao    ${MEUS_BOLETOS_HOME}
    Swipe para encontrar elemento            50    50    50      10     2000	     ${BOLETO_BTN_VER_MEUS_BOLETOS}
    Clicar no botao    ${BOLETO_BTN_AJUSTES}
    clicar no botao    ${BOLETO_SELECT_ATIVA_DESATIVAR_DDA}
    clicar no botao    ${BOLETO_BTN_SALVAR_ALTERACOES}
    Clicar no botao    ${BOLETO_BTN_CONFIRMA_CANCELAMENTO}

Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    Clicar no botao    ${BOLETO_BTN_A_VENCER}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Swipe para validar elemento    50    90    50    20    2000    ${BOLETO_ESCOLHER_PAGAMENTO}
    Clicar no botão até ele não estar mais visível    ${BOLETO_ESCOLHER_PAGAMENTO}
    Inserir senha válida boletos

Quando realizo o fluxo de pagamento do boleto em dia validando detalhes com senha válida
    Clicar no elemento    ${BOLETO_BTN_A_VENCER}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Verificar se elemento está visível    ${BOLETO_BTN_VER_DETALHES}
    Clicar no botao    ${BOLETO_BTN_VER_DETALHES}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_CPF_CNPJ}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_DESCONTO}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_ENCARGOS}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_JUROS}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_MULTAS}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_NOME_PAGADOR}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_TOTAL}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_DETALHES_VALOR}
    Swipe para validar elemento    50    90    50    20    1000    ${BOLETO_ESCOLHER_PAGAMENTO}
    Clicar no botão até ele não estar mais visível    ${BOLETO_ESCOLHER_PAGAMENTO}
    Inserir senha válida boletos

Quando realizo o fluxo de agendamento do pagamento do boleto
    Clicar no elemento    ${BOLETO_BTN_A_VENCER}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Clicar no elemento    ${BOLETO_SELECT_DIA_VENCIMENTO}
    Clicar no botão até ele não estar mais visível    ${BOLETO_BTN_CONFIRMAR_PAGAMENTO}
    Sleep    2s
    #Verificar se elemento está visível    ${BOLETO_SELECT_DIA_VENCIMENTO}
    #Clicar no botao    ${BOLETO_SELECT_DIA_VENCIMENTO}
    #Verificar se elemento está visível    ${BOLETO_BTN_CONFIRMAR_AGENDAMENTO}
    Sleep    2s
    Inserir senha válida boletos
    
Quando sigo o fluxo de agendamento de boletos DDA até a tela Detalhes do Pagamento
    Clicar no botao    ${BOLETO_BTN_ACESSAR}
    Swipe para encontrar elemento            50    50    50      10     2000	     ${BOLETO_BTN_VER_MEUS_BOLETOS}
    Verificar se elemento está visível    ${BOLETO_BTN_A_VENCER}
    Clicar no elemento    ${BOLETO_BTN_A_VENCER}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Clicar no elemento    ${BOLETO_SELECT_AGENDAR_PAGAMENTO}
    Clicar no elemento    ${BOLETO_BTN_CALENDARIO_AGENDAMENTO}
    ${data_desconto}=     Pegar próximo dia útil
    ${data_desconto}=     Convert Date    ${data_desconto}    %d
    ${data_desconto}=     Set Variable    //android.view.View[@content-desc="${data_desconto}"]
    Clicar no elemento    ${data_desconto}
    Clicar no elemento    ${BOLETO_BTN_SELECIONAR_DATA}

Quando realizo o fluxo de pagamento do boleto até a seleção de pagamento
    Clicar no elemento    ${BOLETO_BTN_A_VENCER}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}

Quando realizo o fluxo de pagamento do boleto até a tela de senha
    Clicar no elemento    ${BOLETO_BTN_A_VENCER}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Clicar no botão até ele não estar mais visível    ${BOLETO_ESCOLHER_PAGAMENTO}

Quando realizo o fluxo de pagamento do boleto em atraso com senha válida
    Clicar no botao    ${BOLETO_BTN_VENCIDOS}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Clicar no botão até ele não estar mais visível    ${BOLETO_ESCOLHER_PAGAMENTO}
    Inserir senha válida boletos

Quando realizo o fluxo de pagamento do boleto em atraso até a seleção de pagamento
    Clicar no elemento    ${BOLETO_BTN_VENCIDOS}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}

Quando realizo o fluxo de pagamento do boleto boleto em atraso até a tela de senha
    Clicar no elemento    ${BOLETO_BTN_VENCIDOS}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Clicar no botão até ele não estar mais visível    ${BOLETO_ESCOLHER_PAGAMENTO}

Quando acesso a página de Boletos DDA
    Clicar no botao                       ${MEUS_BOLETOS_HOME}
    Clicar no botao                       ${BOLETO_BTN_VER_MEUS_BOLETOS}
    Verificar se elemento está visível    ${BOLETO_BANNER_HOME_DDA}

Quando realizo o fluxo de cancelar o agendamento do boleto
    Clicar no elemento    ${BOLETO_BTN_A_VENCER}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}
    Clicar no elemento    ${boleto}
    Clicar no elemento    ${BOLETO_BTN_CANCELAR_AGENDAMENTO}
    Clicar no elemento    ${BOLETO_BTN_QUERO_CANCELAR}
    Inserir senha válida boletos

Quando o usuário informa o código de barra com erro de digitação 
    [Arguments]        ${cod_barra}
    Clicar no botao    ${BOLETO_BTN_CODIGO_BARRAS}
    Clicar no botao    ${BOLETO_BTN_DIGITAR_CODIGO_BARRAS}
    Inserir texto      ${BOLETO_INPUT_CODIGO_BARRAS}            ${cod_barra}
    Clicar no botao    ${BOLETO_BTN_CONTINUAR}

Quando informo um valor menor do que o mínimo
    Verificar se elemento está visível    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Click Element    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Inserir texto    ${BOLETO_CAMPO_VALOR_DEPOSITO}    1
    Press Keycode    66

Quando informo um valor maior do que o máximo
    Verificar se elemento está visível    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Click Element    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Inserir texto    ${BOLETO_CAMPO_VALOR_DEPOSITO}    9999999
    Press Keycode    66

Quando informo um valor para depósito via boleto
    [Arguments]        ${valor}
    Verificar se elemento está visível    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Click Element    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Inserir texto    ${BOLETO_CAMPO_VALOR_DEPOSITO}    ${valor}
    Press Keycode    66
    Pegar data posterior   0
    IF    ${data_posterior} == 1
        Clicar no botao    ${BOLETO_SETA_PROXIMO_MES}
        Clicar no botao    //android.view.View[contains(@content-desc,'${data_posterior}')]
        Clicar no botao    ${BOLETO_OK_DATA_VENCIMENTO}
    ELSE
        Clicar no botao    //android.view.View[contains(@content-desc,'${data_posterior}')]
        Clicar no botao    ${BOLETO_OK_DATA_VENCIMENTO}       
    END
    Clicar no botao        ${BOLETO_BTN_GERAR_BOLETO}

Quando acesso a tela de pagar por código de barras pelo menu lateral
    Acessar tela pagar contas com Código de Barras

Quando o cliente clica no Trazer dinheiro
    Verificar se elemento está visível    ${HOME_BTN_ACESSO_RAPIDO}
    Swipe para encontrar elemento    50    80    50    30    1000    ${HOME_BTN_TRAZER_DINHEIRO}

Quando informo um valor e seleciono a data de vencimento atual
    [Arguments]    ${valor}
    Verificar se elemento está visível    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Click Element    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Inserir texto    ${BOLETO_CAMPO_VALOR_DEPOSITO}    ${valor}
    Press Keycode    66
    Clicar no botao    ${BOLETO_BTN_OK_CALENDARIO}
    Clicar no botao    ${BOLETO_BTN_GERAR_BOLETO}

Quando informo um valor e informo uma data que cai no final de semana
    Verificar se elemento está visível    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Click Element    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Inserir texto    ${BOLETO_CAMPO_VALOR_DEPOSITO}    2000
    Press Keycode    66
    ${data}=             Pegar próximo final de semana
    ${fds_portugues}=    Formatar mês pra português    ${data}
    ${fds_portugues}=    Set Variable    //android.view.View[@content-desc="${fds_portugues}"]
    #Verificar se elemento está visível    ${BOLETO_CALENDARIO_PROXIMO_MES}
    #Verificar se elemento está visível    ${BOLETO_SETA_PROXIMO_MES}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${fds_portugues}
    IF    '${status}' == '${true}'
        Clicar no botao    ${fds_portugues}
    ELSE IF    '${status}' == '${false}'
        #Clicar no botao    ${BOLETO_CALENDARIO_PROXIMO_MES}
        #Clicar no botao    ${BOLETO_SETA_PROXIMO_MES}
        Clicar no botao    ${fds_portugues}
    END
    Clicar no botao    ${BOLETO_CALENDARIO_BTN_OK}

###E
E sou redirecionado à home de conta
    Clicar no botao    ${BOLETO_BTN_OK_ENTENDI}
    Verificar se elemento está visível    ${HOME_BTN_MENU} 

E Ativo novamente o DDA
    clicar no botao     ${BOLETO_BTN_ACESSAR}
    Swipe para encontrar elemento    50     50     50    10  1000    ${BOLETO_BTN_ATIVAR_DDA}
    Clicar no botao    ${BOLETO_BTN_OK_ENTENDI}
    Verificar se elemento está visível    ${HOME_BTN_MENU}

E consigo visualizar o comprovante de pagamento
    Clicar no botao    ${BOLETO_BTN_VER_COMPROVANTE}
    Verificar se elemento está visível    ${BOLETO_TXT_TELA_COMPROVANTE}

E informo o codigo de barras
    Clicar no botao    ${BTN_PAGAR_CONTA}
    Clicar no botao    ${BTN_CODIGO_BARRAS}
    Clicar no botao    ${BOLETO_BTN_DIGITAR_COD_BARRA}
    Input Text         ${BOLETO_CAMPO_COD_BARRA}    ${boletos.codigo_barras_boleto}
    Clicar no botao    ${BOLETO_BTN_CONTINUAR}

E consigo visualizar no extrato o meu pagamento realizado
    Swipe para baixo
    Swipe para baixo 
    Clicar no botao    ${BOLETO_BTN_MEU_EXTRATO}
    ${boleto_pago}=    Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Verificar se elemento está visível    ${EXTRATO_LABEL_1}
    Swipe para validar elemento    50    90    50    20    2000    ${boleto_pago}
    Clicar no elemento    ${boleto_pago}
    Verificar se elemento está visível    ${BOLETO_COMPROVANTE_EXTRATO}

E consigo visualizar no extrato o meu pagamento
    Swipe para baixo
    Clicar no botao    ${BOLETO_BTN_MEU_EXTRATO}
    ${boleto_pago}=    Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Verificar se elemento está visível    ${EXTRATO_LABEL_1}
    Swipe para validar elemento    50    90    50    20    2000    ${boleto_pago}
    Verificar se elemento está visível    ${boleto_pago}

E digito a senha errada
    Verificar se elemento está visível    ${BOLETO_TXT_DIGITE_SENHA}
    Inserir texto no elemento selecionado    ${boletos.senha_errada}
    Clicar no botao    ${BOLETO_BTN_CONFIRMAR_SENHA}

E visualizo meu agendamento na aba Futuros do Extrato
    Clicar no botao    ${BOLETO_BTN_EXTRATO}
    Clicar no botao    ${EXTRATO_BTN_FUTURO}
    Verificar se elemento está visível     ${EXTRATO_FUTURO_LABEL1}
    ${boleto_agendado}=    Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto_agendado}
    Verificar se elemento está visível    ${boleto_agendado}

E consigo visualizar o comprovante de agendamento do boleto
    Clicar no botao    ${EXTRATO_BTN_TOP_VOLTAR}
    Clicar no botao    ${BOLETO_BTN_VOLTAR_AGENDADO}
    Clicar no botao    ${BOLETO_BTN_A_VENCER}
    ${boleto_agendado}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto_agendado}
    Clicar no botao    ${boleto_agendado}
    Verificar se elemento está visível    ${BOLETO_MSG_COMPROVANTE_AGENDADO}

E consigo reagendar este boleto
    Clicar no elemento                                ${BOLETO_BTN_PAGAR_CONTA}
    Verificar se elemento está visível                ${BOLETO_SELECT_DIA_VENCIMENTO}

E clico no botão Pagar
    Clicar no botao    ${HOME_BTN_PAGAR}

E clico no botão Pagar no Menu Lateral
    Clicar no botao    ${MENU_LATERAL_BTN_PAGAR}

E clico no botão Pagar no Menu Lateral diretamente
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Clicar no botao    ${MENU_LATERAL_BTN_PAGAR}

E clico no botão Pagar Conta no Menu Lateral
    Clicar no botao    ${HOME_TEXTVIEW_PAGAR_CONTA}

E clico no botão “${botao}"
    ${botao}              Set Variable        xpath=//android.widget.Button[@content-desc="${botao}"]
    Clicar no botao    ${botao}    

E informo um codigo de barras com valor de multa
    Inserir texto      ${BOLETO_INPUT_CODIGO_BARRAS}            ${linha_digitavel}
    Clicar no botao    ${BOLETO_BTN_CONTINUAR}

E confirmo o pagamento do boleto
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    Sleep    5s
    Input Text    ${TOKEN_DIGITAR_SENHA_CARTAO}    159357
    Press Keycode     66

E o botão "Compartilhar comprovante" estará habilitado
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_TXT_COMPARTILHAR}

E clico no ícone “X” da tela boleto pago com sucesso
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_PAGO}       90s
    Clicar no botao    ${BOLETO_BTN_FECHAR_SUCESSO}

E clico no botão “Novo Pagamento” da tela boleto pago com sucesso
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_PAGO}       90s
    Clicar no botao    ${BOLETO_BTN_NOVO_PAG_SUCESSO}

E clico no botão “Minha conta” da tela boleto pago com sucesso
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_PAGO}       90s
    Clicar no botao    ${BOLETO_BTN_MINHA_CONTA_SUCESSO}

E clico no botão “Voltar” da tela boleto pago com sucesso
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_PAGO}       90s
    Clicar no botao    ${BOLETO_BTN_VOLTAR_AGENDADO}

E consigo visualizar meu pagamento feito na opção “Saída” no Extrato
    Clicar no botão até elemento aparecer    ${BOLETO_BTN_VOLTAR_AGENDADO}    ${HOME_SALDO_CONTA}
    Verificar se elemento está visível    ${HOME_SALDO_CONTA}
    Clicar no botao    ${HOME_BTN_VER_EXTRATO}
    Clicar no botao    ${EXTRATO_BTN_SAIDA}
    ${boleto_pago}=    Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Verificar se elemento está visível    ${EXTRATO_LABEL_1}
    Swipe para validar elemento    50    90    50    20    2000    ${boleto_pago}
    Clicar no elemento    ${boleto_pago}
    Verificar se elemento está visível    ${BOLETO_COMPROVANTE_EXTRATO}

E clico no botão “Ver meu extrato” da tela boleto pago com sucesso
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_PAGO}       90s
    Verificar se elemento está visível com tempo de espera    ${BOLETO_BTN_EXTRATO}    60s
    Clicar no botao    ${BOLETO_BTN_EXTRATO}

E consigo ver meu pagamento quando clico na opção “Tudo” do Extrato
    Clicar no botao    ${EXTRATO_BTN_TUDO}
    ${boleto_pago}=    Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Verificar se elemento está visível    ${EXTRATO_LABEL_1}
    Swipe para validar elemento    50    90    50    20    2000    ${boleto_pago}
    Clicar no elemento    ${boleto_pago}
    Verificar se elemento está visível    ${BOLETO_COMPROVANTE_EXTRATO}

E devo validar o código de barras, botão copiar e botão baixar
    Verificar se elemento está visível    ${BOLETO_CODIGO_DE_BARRAS}
    Verificar se elemento está visível    ${BOLETO_BTN_COPIAR_CODIGO}
    Verificar se elemento está visível    ${BOLETO_BTN_BAIXAR_CODIGO} 

###ENTÃO
Então não visualizo o botão de “Boletos DDA”
    Verificar se elemento está visível     ${MENU_LATERAL_BTN_PAGAR} 
    Page Should Not Contain Element        ${BOLETOS_BTN_BOLETOSDDA}

Então não visualizo o botão de “Boletos DDA” no menu lateral
    E clico no botão Pagar Conta no Menu Lateral
    Page Should Not Contain Element        ${BOLETOS_BTN_BOLETOSDDA_MENU_LAT}

Então não visualizo o botão de “Boletos DDA” na minha conta
    Page Should Not Contain Element           ${BOLETOS_BTN_BOLETOSDDA_MENU_LAT}
    
Então visualizo que desabilitei o DDA com sucesso
    Verificar se elemento está visível    ${BOLETO_TEXTVIEW_CANCELADO_COM_SUCESSO}
    Verificar se elemento está visível com tempo de espera    ${BOLETO_TEXTVIEW_CANCELADO_COM_SUCESSO}      60s

Então visualizo que foi feito o pagamento
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_PAGO}       90s

Então sou direcionado a uma tela de saldo insuficiente
    Clicar no botão até ele não estar mais visível    ${BOLETO_ESCOLHER_PAGAMENTO}
    Inserir senha válida boletos
    Verificar se elemento está visível    ${BOLETO_MSG_SALDO_INSUFICIENTE}

Então recebo um pop-up de senha inválida
    Validar mensagem com tempo de espera    ${boletos.mensagem.senha_invalida}       90s

Então recebo um modal de senha inválida
    Verificar se elemento está visível       ${SENHA_INVALIDA_BOLETOS}

Então visualizo que foi agendado o pagamento
    Verificar se elemento está visível com tempo de espera    ${BOLETO_MSG_BOLETO_AGENDADO}       90s

Então não visualizo o banner de “Boletos DDA"
    Page Should Not Contain Element    ${BOLETO_BTN_ACESSAR}

Então sou direcionado a uma tela com todos os boletos cadastrados no meu CPF
    Verificar se elemento está visível    ${BOLETO_TXT_BOLETOS_EMITIDOS}
    Verificar se elemento está visível    ${BOLETO_VENCE_HOJE}
    ${boleto}=    Set Variable    //android.view.View[contains(@content-desc,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${boleto}

Então o agendamento do boleto é cancelado
    Validar mensagem com tempo de espera      ${boletos.mensagem.agendamento_cancelado}    90s

Então devo visualizar uma mensagem que a conta esta bloqueada
    [Arguments]         ${mensagem}
    Validar mensagem    ${mensagem}

Então não consigo informar uma data retroativa à data atual
    Pegar data anterior    1
    IF    ${data_anterior} == 0
        Page Should Not Contain Element    ${BOLETO_SETA_MES_ANTERIOR}
    ELSE
        Element Should Be Disabled    //android.view.View[contains(@content-desc,'${data_anterior}')]
    END

Então não consigo informar uma data superior a 35 dias ante a data atual
    Pegar data posterior   35
    Clicar no botao    ${BOLETO_SETA_PROXIMO_MES}
    Element Should Be Disabled    //android.view.View[contains(@content-desc,'${data_posterior}')]
    Page Should Not Contain Element    ${BOLETO_SETA_PROXIMO_MES}

Então não deve mostrar a opção de Fazer Depósito
    ${elemento}=    Run Keyword And Return Status    Page Should Not Contain Element    ${HOME_BTN_FAZER_DEPOSITO}
    WHILE    '${elemento}' == '${true}'    limit=10s    on_limit=pass    on_limit_message=Elemento não é exibido na página.
        Do Swipe By Percent     90      40      10      40
        ${elemento}=    Run Keyword And Return Status    Page Should Not Contain Element    ${HOME_BTN_FAZER_DEPOSITO}
    END
    Page Should Not Contain Element    ${HOME_BTN_FAZER_DEPOSITO}

Então visualizo nos seus detalhes o resumo da conta e o valor da multa
    ${valor_multa}=    Set Variable    //android.widget.EditText[contains(@text,'${valor_multa}')]
    Swipe para validar elemento    50    90    50    20    2000        ${valor_multa}

Então visualizo o comprovante de pagamento
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_TXR_VER_COMPROVANTE}  
    Verificar se elemento está visível com tempo de espera    ${BOLETO_TXR_VER_COMPROVANTE}     60s
    #Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_TXR_VER_COMPROVANTE}

Então sou direcionado para a tela Meus Boletos - DDA
    Verificar se elemento está visível    ${BOLETO_BANNER_HOME_DDA}
    Verificar se elemento está visível    ${BOLETO_BTN_A_VENCER}

Então sou direcionado para a home da conta
    Verificar se elemento está visível    ${HOME_SALDO_CONTA}

Então sou direcionado para a tela de Extrato
    Verificar se elemento está visível    ${EXTRATO_BTN_TUDO}

Então visualizo uma mensagem informando que o "Valor deve ser maior que o mínimo"
    Verificar se elemento está visível    ${BOLETO_TXT_ERRO_VALOR_DEPOSITO}
    Element Text Should Be    ${BOLETO_TXT_ERRO_VALOR_DEPOSITO}    ${boletos.mensagem.minimo_deposito}

Então visualizo uma mensagem informando que o "Valor deve ser menor que o máximo"
    Verificar se elemento está visível    ${BOLETO_TXT_ERRO_VALOR_DEPOSITO}
    Element Text Should Be    ${BOLETO_TXT_ERRO_VALOR_DEPOSITO}    ${boletos.mensagem.maximo_deposito}

Então visualizo uma mensagem informando que “Não é possível gerar mais que dois boletos por dia“
    [Arguments]          ${menssagem}
    validar mensagem     ${menssagem}
    
Então consigo gerar meu boleto depósito com sucesso
    Verificar se elemento está visível    ${BOLETO_TXT_BOLETO_GERADO_COM_SUCESSO}

Então visualizo uma mensagem informando "A data de vencimento não pode ser em finais de semana"
    Wait Until Page Contains    ${boletos.mensagem.vencimento_fds}

Entao devo ser direcionado a um menu com várias opções de pagamentos
    Verificar se elemento está visível   ${BTN_PAGAR_PIX}
    Verificar se elemento está visível   ${BTN_PAGAR_CONTA}
    Verificar se elemento está visível   ${BTN_TRANSFERIR_DINHEIRO}
    Verificar se elemento está visível   ${BTN_SACAR_DINHEIRO}
    Verificar se elemento está visível   ${BTN_PAGAR_RECARREGAR_CELULAR}
    Verificar se elemento está visível   ${BTN_PAGAR_BOLETOS_DDA}
    Verificar se elemento está visível   ${BTN_DEBITO_AUTOMATICO}

Então deve mostrar a opção de ativar o token
    Inserir senha   ${boletos.senha}
    Verificar se elemento está visível    ${LOGIN_BTN_VAMOS_COMECAR}

Então deve mostrar a tela efetivação
    Inserir senha   ${boletos.senha}
    Seguir para o token
    Inserir token SMS    4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}

Então deve mostrar a tela de detalhes com o valor total com o desconto aplicado
    ${valor_desconto}=    Set Variable    xpath=//android.view.View[contains(@content-desc,"${valor_desconto}")]
    Wait Until Page Contains Element    ${valor_desconto}    15s
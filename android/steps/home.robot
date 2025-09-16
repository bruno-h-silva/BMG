*** Settings ***
Resource    ../resources/base.robot
 
*** Keywords ***

###DADO
Dado que cliente acessa o menu lateral
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral

Dado que cliente acessa o menu lateral após validar Token
    [Arguments]                              ${cpf}      ${senha}
    Logar no app validando Token SMS         ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral

Dado que cliente acessa o menu lateral após validar Token resumido
    [Arguments]                              ${cpf}      ${senha}
    Logar no app validando Token SMS resumido         ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral

Dado que estou na home do aplicativo
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha}

###QUANDO
Quando acesso a tela do extrato para validar o agendamento
    Clicar no botao                  ${HOME_BTN_VER_EXTRATO}
    sleep   2
    E seleciono o agendamento        ${EXTRATO_PERIODO_60DIAS}  
 
Quando o cliente acessa o menu lateral
    Clicar no botao                          ${HOME_BTN_MENU}
    Sleep   2
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO} 

Quando o cliente clica em recarga celular
    Clicar no botao   ${HOME_BTN_RECARGA_CELULAR}

Quando o cliente clica em faça um pix
    Clicar no botao    ${HOME_BTN_FACA_UM_PIX}

Quando o cliente clica em extrato
    clicar no botao    ${MENU_LATERAL_VER_EXTRATO}

Quando o cliente clica em tranferir dinheiro
    Clicar no botao    ${HOME_LATERAL_TRANSFERIR_DINHEIRO}

Quando o cliente clica em debito automatico
    Swipe para encontrar elemento     50     50     50    10  1000         ${HOME_BTN_DEBITO_AUTOMATICO}

Quando o cliente clica em sacar dinheiro
    Swipe para encontrar elemento     50     50     50    10  1000         ${HOME_BTN_SACAR_DINHEIRO}

Quando o cliente clica em ver comprovantes
    Swipe para encontrar elemento     50     50     50    10  1000         ${HOME_BTN_VER_COMPROVANTES}

Quando o cliente clica em open finance
    Swipe para encontrar elemento     50     50     50    10  1000         ${HOME_BTN_OPEN_FINANCE}

Quando o cliente clica em Minhas configurações
    Swipe Up to element    ${HOME_BTN_MINHA_CONFIG}
    Clicar no elemento    ${HOME_BTN_MINHA_CONFIG}

Quando o cliente clica em "pagar"
    Clicar no Elemento    ${MENU_LATERAL_BTN_PAGAR}

Quando o cliente clica em "minha conta"
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_MINHA_CONTA_LATERAL}
    Clicar no elemento    ${HOME_BTN_MINHA_CONTA_LATERAL}

Quando o cliente clica em "cartao de credito consignado"
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}
    Clicar no elemento    ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}
    
Quando o cliente clica em "emprestimo"
    Verificar se elemento está visível     ${HOME_BTN_RECARGA_CELULAR}
    Swipe para validar elemento     50     50     50    10  1000     ${HOME_BTN_EMPRESTIMO}
    Clicar no elemento    ${HOME_BTN_EMPRESTIMO}
    
Quando o cliente clica em Ajuda
    Swipe para validar elemento     70     50     50    10  1000      ${HOME_BTN_AJUDA}
    Clicar no elemento    ${HOME_BTN_AJUDA}

Quando o cliente clica em trazer dinheiro
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_TRAZER_DINHEIRO}
    Clicar no elemento    ${HOME_BTN_TRAZER_DINHEIRO} 

Quando o cliente clica em abra sua conta bmg empresa
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_ABRA_SUA_CONTA_BMG_EMP}
    Clicar no elemento    ${HOME_BTN_ABRA_SUA_CONTA_BMG_EMP} 

Quando o cliente clica em cartao de credito consignado
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}
    Clicar no elemento    ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}

Quando o cliente clica em Alterar dados pessoais 
    Clicar no botao                       ${HOME_BTN_ALTERAR_DADOS_PESSOAIS}

Quando o cliente clica em fale com a duda
    Swipe para validar elemento     50     50     50    10  1000    ${HOME_BTN_FALE_COM_BMG}
    Clicar no botao    ${HOME_BTN_FALE_COM_BMG}
    Swipe para validar elemento     50     50     50    10  1000    ${HOME_BTN_FALE_DUDA}
    Clicar no botao    ${HOME_BTN_FALE_DUDA}

Quando o cliente clica em fale com a duda via whatsapp
    Swipe para validar elemento     50     50     50    10  1000    ${HOME_BTN_FALE_COM_BMG}
    Clicar no botao    ${HOME_BTN_FALE_COM_BMG}
    Swipe para validar elemento     50     50     50    10  1000    ${HOME_BTN_VIA_WHATSAPP}
    Clicar no botao    ${HOME_BTN_VIA_WHATSAPP}

Quando o cliente clica em fale com a duda via telefone
    Swipe para validar elemento     50     50     50    10  1000    ${HOME_BTN_FALE_COM_BMG}
    Clicar no botao    ${HOME_BTN_FALE_COM_BMG}
    Swipe para validar elemento     50     50     50    10  1000    ${HOME_BTN_POR_TELEFONE}
    Clicar no botao    ${HOME_BTN_POR_TELEFONE}

Quando o cliente clica em Planos de benefícios
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO} 
    Swipe para encontrar elemento            50     50     50    10  1000     ${HOME_BTN_PLANO_BENEFICIOS}

Quando o cliente clica em Loja Virtual Bmg
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO} 
    Swipe para encontrar elemento            50     50     50    10  1000     ${HOME_BTN_LOJA_VIRTUAL}

Quando o cliente clica em Segurança
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_TEXTVIEW_SEGURANCA}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_DICAS_DE_SEGURANCA}

Quando o cliente clica em Imposto de Renda
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_INFORMES}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_TEXT_VIEW_IMPOSTO_RENDA}

Quando o cliente clica em Extratos consolidados
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_INFORMES}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_EXTRATO_CONSOLIDADO}

Quando o cliente clica em configurar biometria
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_MINHA_CONFIG}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_CONF_BIOMETRIA}

Quando o cliente clica em meus limites de Pix
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_MINHA_CONFIG}
    Swipe para baixo
    Clicar no elemento    ${HOME_BTN_CONF_LIMITES}
    Clicar no elemento    ${HOME_BTN_CONF_LIMITES_PIX}

Quando o cliente clica em Revisar meus dados
    Verificar se elemento está visível       ${MENU_LATERAL_VER_EXTRATO}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_MINHA_CONFIG}
    Swipe para baixo
    Clicar no elemento    ${HOME_BTN_CONF_REVISAR_MEUS_DADOS}

Quando o cliente clica em fale com o BMG
    Swipe para validar elemento     50     50     50    10  1000     ${HOME_BTN_FALE_COM_BMG} 
    Clicar no elemento    ${HOME_BTN_FALE_COM_BMG}

Quando o cliente clica em Informes
    Swipe para validar elemento     50     50     50    10  1000     ${HOME_BTN_INFORMES}    
    Clicar no elemento    ${HOME_BTN_INFORMES}

Quando o cliente clica em Poupa pra mim
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_POUPA_PARA_MIM}
    Clicar no elemento    ${HOME_BTN_POUPA_PARA_MIM}

Quando o cliente clica no Duvidas frequentes
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_AJUDA}
    Clicar no elemento                                                ${HOME_BTN_AJUDA}
    Wait Until Element Is Visible                                     ${HOME_BTN_DUVIDAS_FREQUENTES}
    Clicar no elemento                                                ${HOME_BTN_DUVIDAS_FREQUENTES}

Quando o cliente clica no Meu cashback
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_MEU_CASHBACK}
    Clicar no elemento                                                ${HOME_BTN_MEU_CASHBACK}                             

Quando seleciono uma transação PIX que tenho agendada
    Clicar no botao                  ${HOME_BTN_VER_EXTRATO}
    Filtrar extrato por Período      ${EXTRATO_PERIODO_120DIAS}
    Clicar no elemento               ${EXTRATO_BTN_FUTURO}
    Clicar no elemento               ${PIX_VIEW_AGENDADO} 

Quando informo um valor para depósito
    [Arguments]        ${valor}
    Verificar se elemento está visível    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Click Element    ${BOLETO_CAMPO_VALOR_DEPOSITO}
    Inserir texto    ${BOLETO_CAMPO_VALOR_DEPOSITO}    ${valor}
    Press Keycode    66

Quando visualizar o botão compartilhar
    Verificar se elemento está visível    ${HOME_MENU_COMPARTILHAR}

Quando insiro um código de barras válido
    [Arguments]  ${cpf}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Numerify    text=.##
    ${valor}=    Set Variable    0${valor}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Gerar boleto de depósito pela API    ${valor}    ${data}    ${cpf}
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['LinhaDigitavel']}
    Sleep    5s
    Clicar no botao    ${HOME_PAGAMENTO_COD_BARRA}
    Clicar no botao    ${BOLETO_BTN_DIGITAR_CODIGO_BARRAS}
    Inserir texto      ${BOLETO_INPUT_CODIGO_BARRAS}            ${linha_digitavel}
    Clicar no botao    ${BOLETO_BTN_CONTINUAR}

###ENTAO
Então deve visualizar todos os atalhos
    Verificar se elemento está visível    ${HOME_BTN_RECARGA_CELULAR}

Então deve ser direcionado para recarga de celular
    Verificar se elemento está visível    ${HOME_TEXTVIEW_RECARGA_CELULAR}

Então deve ser direcionado para tela pix
    Verificar se elemento está visível    ${PIX_BTN_IR} 

Então deve ser direcionado para tela de extrato
    Verificar se elemento está visível    ${HOME_TEXTVIEW_SALDO}

Então deve ser direcionado para tela de transferencia
    Verificar se elemento está visível    ${HOME_TEXTVIEW_TRANSFERENCIA}
    Element Should Contain Text           ${HOME_TEXTVIEW_TRANSFERENCIA}    Transferências
    
Então deve ser direcionado para tela debito automatico
    Verificar se elemento está visível    ${HOME_BTN_CADASTRAR_NOVO_DEBITO}

Então deve ser direcionado para tela sacar dinheiro
    Verificar se elemento está visível    ${HOME_TEXTVIEW_SAQUE_PELO_APP}

Então deve ser direcionado para tela de ver comprovantes
    Verificar se elemento está visível    ${HOME_TEXTVIEW_COMPROVANTES}

Então deve ser direcionado para tela de open finance
    Verificar se elemento está visível    ${HOME_TEXTVIEW_MELHORE_ANALISE}

Então deve ser direcionado para tela de sua conta bmg empresa
    Verificar se elemento está visível    ${HOME_TEXTVIEW_ABERTURA_CONTA_PJ}
    Verificar se elemento está visível    ${ABRA_SUA_CONTA_QUE_BOM_TER_VOCE}

Então deve ser direcionado para tela cartao de credito consignado
    Sleep    5s
    Verificar se elemento está visível    ${TELA_BMG_CARD}

Então deve visualizar seus dados pessoais 
    Verificar se elemento está visível    ${HOME_TEXTVIEW_NOME_USUARIO}                
    Verificar se elemento está visível    ${HOME_TEXTVIEW_ENDERECO_USUARIO}                                     
    Verificar se elemento está visível    ${HOME_TEXTVIEW_TELEFONE_USUARIO}                  
    Verificar se elemento está visível    ${HOME_TEXTVIEW_WPP_USUARIO}

Então deve visualizar a tela de alterar email
    Sleep    1s
    Swipe para encontrar elemento     50     70     50    10    500    ${HOME_BTN_ALTERAR_EMAIL}
    Verificar se elemento está visível    ${HOME_INPUT_ALTERAR_EMAIL}
    Verificar se elemento está visível    ${HOME_INPUT_CONFIRMAR_EMAIL}
    Verificar se elemento está visível    ${HOME_BTN_SALVAR_ALTERACOES}

Então deve alterar seu telefone
    [Arguments]              ${mensagem}
    ${TELEFONE_ALEATORIO}=     Set Variable    31 999565411
    Clicar no botao          ${HOME_TEXTVIEW_ALTERAR_TELEFONE} 
    Verificar se o texto está visível                ${home.mensagem.alterar_telefone}
    Sleep    5s
    Clicar no botao          ${HOME_INPUT_ALTERAR_TELEFONE} 
    Limpar texto do campo    ${HOME_INPUT_ALTERAR_TELEFONE} 
    Inserir texto            ${HOME_INPUT_ALTERAR_TELEFONE}     ${TELEFONE_ALEATORIO} 
    Clicar no botao          ${HOME_INPUT_CONFIRMAR_TELEFONE}
    Limpar texto do campo    ${HOME_INPUT_CONFIRMAR_TELEFONE}
    Inserir texto            ${HOME_INPUT_CONFIRMAR_TELEFONE}   ${TELEFONE_ALEATORIO} 
    Press Keycode     66
    Clicar no botao          ${HOME_BTN_SALVAR_ALTERACOES}
    Verificar se o texto está visível                ${mensagem}

Então deve alterar seu endereço
    [Arguments]                          ${cep}         ${mensagem}    
    ${NUMERO_ALEATORIO}                  FakerLibrary.Numerify   ###
    Clicar no botao                      ${HOME_TEXTVIEW_ALTERAR_ENDERECO} 
    Verificar se o texto está visível    ${home.mensagem.alterar_endereco}
    Sleep    3s
    Clicar no botao                      ${HOME_INPUT_CEP}
    Limpar texto do campo                ${HOME_INPUT_CEP}
    Inserir texto                        ${HOME_INPUT_CEP}                  ${cep} 
    Clicar no botao                      ${HOME_INPUT_NUMERO_ENDERECO}
    Limpar texto do campo                ${HOME_INPUT_NUMERO_ENDERECO}
    Inserir texto                        ${HOME_INPUT_NUMERO_ENDERECO}      ${NUMERO_ALEATORIO}
    Press Keycode     66
    Clicar no botao                      ${HOME_BTN_SALVAR_ALTERACOES}
    Verificar se o texto está visível    ${mensagem}

Então deve ser direcionado para tela minha conta
    Sleep    2
    Verificar se elemento está visível    ${HOME_TEXTVIEW_MINHA_CONTA}

Então deve ser direcionado para tela de pagar
    Verificar se elemento está visível    ${HOME_TEXTVIEW_PAGAR_CONTA}
    Verificar se elemento está visível    ${MENU_LATERAL_BTN_PAGAR}

Então deve ser direcionado para tela de emprestimo
    Verificar se elemento está visível    ${TELA_MEUS_EMPRESTIMOS}
    Verificar se elemento está visível    ${HOME_BTN_EMPRESTIMO}

Então deve retornar opções de minhas configurações
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_CONFIGURACOES_CONTA}

Então deve retornar opção de ajuda
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_DUVIDAS_FREQUENTES}

Então deve ser direcionado para tela de Planos de benefícios
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXTVIEW_PLANO_BENEFICIOS} 
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Loja Virtual Bmg
    [arguments]    ${mensagem}
    Wait Until Element Is Visible             ${HOME_TEXTVIEW_LOJA_VIRTUAL}       
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Bmg Chip
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXTVIEW_BMG_CHIP} 
    Page Should Contain Text                  ${mensagem}
 
Então deve ser direcionado para tela de Dicas de Segurança
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_BTN_DICAS_DE_SEGURANCA}
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Imposto de Renda
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXT_TITULO} 
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Extratos consolidados
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXT_TITULO} 
    Page Should Contain Text                  ${mensagem}
    
Então deve conseguir Alterar ou Cadastrar seu whatsapp   
    [arguments]    ${mensagem} 
    ${TELEFONE_ALEATORIO}    FakerLibrary.Numerify   11 9########
    Validar fluxo cadastrar/alterar whatsapp         ${TELEFONE_ALEATORIO}
    Verificar se o texto está visível                ${mensagem}
  
Então deve ser direcionado para tela de configurar biometria 
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXT_TITULO} 
    Page Should Contain Text                  ${mensagem}
 
Então deve ser direcionado para tela de meus limites de Pix
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXT_TITULO} 
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Revisar meus dados
    Verificar se elemento está visível        ${HOME_IMG_REVISAR_MEUS_DADOS} 

Então sou redirecionado para a duda
    Verificar se elemento está visível     ${ONBOARDING_TITULO_DUDA}

Então sou redirecionado para a tela via whatsapp
    [Arguments]                 ${texto}
    Verificar se elemento está visível     ${VIA_WHATSAPP_O_QUE_PODE} 
    Verificar se o texto está visível      ${texto}

Então sou redirecionado para a tela central relacionamento
    Verificar se elemento está visível    ${HOME_TEXTVIEW_CENTRAL_RELACIONAMENTO} 

Então deve ser apresentado os canais de atendimento
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_FALE_DUDA}   
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_VIA_WHATSAPP} 
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_POR_TELEFONE}  

Então deve ser apresentado as opções de informes
    Swipe para validar elemento     50     50     50    10  1000          ${HOME_TEXT_VIEW_IMPOSTO_RENDA}
    Swipe para validar elemento     50     50     50    10  1000          ${HOME_BTN_EXTRATO_CONSOLIDADO}

Então deve ser direcionado para a tela de Poupa pra mim
    Verificar se elemento está visível    ${HOME_BTN_ADERIR}

Então deve ser direcionado para a tela Mensagens Transacionais
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_TEXTVIEW_MGS_TRANSACIONAIS}

Então deve ser direcionado para a tela de Cancelamento de conta
    Swipe Up to element    ${HOME_TEXTVIEW_CANCELAMENTO_CONTA}
    #Swipe para validar elemento     50     50     50    10  1000      ${HOME_TEXTVIEW_CANCELAMENTO_CONTA}

Então deve ser direcionado para a tela de Duvidas frequentes
    Verificar se elemento está visível    ${HOME_TEXTVIEW_DUVIDAS_FREQUENTES}

Então deve ser direcionado para a tela de Alterar dados pessoais
    Verificar se elemento está visível    ${HOME_TELA_DADOS_PESSOAIS}
    Verificar se elemento está visível    ${HOME_TEXTVIEW_ALTERAR_TELEFONE}
    Verificar se elemento está visível    ${HOME_TEXTVIEW_WPP_USUARIO}

Então deve ser direcionado para a tela de Atualização cadastral
    Sleep                                 time_=25 seconds
    clicar no botao                       ${LOGIN_BTN_SENHA_CARTAO}
    Verificar se elemento está visível    ${HOME_TEXTVIEW_ATUALIZACAO_CADASTRAL}

Então deve ser direcionado para a tela de Meu cashback
    Verificar se elemento está visível    ${HOME_TEXTVIEW_MEU_CASHBACK}

Então não consigo cancelar o agendamento deste PIX
    E verifico se o agendamento foi cancelado      ${EXTRATO_PERIODO_120DIAS}
    Sleep    4
    Page Should Contain Text                        Pagamento pix

Então devo conseguir clicar no botão compartilhar
    Element Should Be Enabled    ${HOME_MENU_COMPARTILHAR}

Então deve ser direcionado para a tela de Trazer dinheiro
    Verificar se elemento está visível    ${HOME_TXT_TELA_TRAZER_DINHEIRO}

###E
E clica na opção Configurar Notificações
    Swipe para validar elemento     50     50     50    10  1000     ${HOME_BTN_CONFIG_NOTIFICACOES} 
    Clicar no botao                       ${HOME_BTN_CONFIG_NOTIFICACOES}

E clica na opção Encerramento da conta
    Swipe Up to element    ${HOME_BTN_ENCERRAMENTO_CONTA}
    #Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_ENCERRAMENTO_CONTA}
    Clicar no botao                       ${HOME_BTN_ENCERRAMENTO_CONTA}

E clica na opção Configuração da Conta
    Swipe para encontrar elemento     50     50     50    10  1000    ${HOME_BTN_CONFIGURACOES_CONTA}

E clica na opção Alterar Dados Pessoais
    Clicar no botao    ${HOME_ALTERAR_DADOS_PESSOAIS}

E clica na opção Atualização cadastral
    Clicar no botao    ${HOME_ATUALIZACAO_CADASTRAL}

E clico no botão cancelar
    Clicar no elemento             ${PIX_AGENDAMENTO_DO_PIX}
    Swipe para validar elemento    50    90    50    20    2000       ${PIX_BTN_CANCELAR_AGENDAMENTO}  
    Clicar no botao                ${PIX_BTN_CANCELAR_AGENDAMENTO}              
    Clicar no botao                ${PIX_BTN_CANCELAR_AGENDAMENTO_CONFIRM}

E cancelo o agendamento 
    Clicar no elemento             ${PIX_VIEW_AGENDADO} 
    Swipe Up to element            ${PIX_BTN_CANCELAR_AGENDAMENTO}  
    Clicar no botao                ${PIX_BTN_CANCELAR_AGENDAMENTO}              
    Clicar no botao                ${PIX_BTN_CANCELAR_AGENDAMENTO_CONFIRM}       
    Adicionar senha Token

E digito minha senha
    [Arguments]         ${senha}    
    Swipe Up to element                     ${PIX_BTN_ENVIAR_PIX_REVISAO}
    Clicar no botao                         ${PIX_BTN_ENVIAR_PIX_REVISAO}        
    Verificar se elemento está visível      ${PIX_LBL_SENHA}
    Inserir texto                           ${PIX_LBL_SENHA}        ${senha} 
    Clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR} 
    Clicar no botao                            ${LOGIN_BTN_ENVIAR_CODIGO}
    Wait Until Element Is Visible              ${TOKEN_LABEL_SENHA}
    Repeat Keyword                             6    Input Text Into Current Element            4
    Sleep    6
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Swipe Up to element                     ${PIX_BTN_ENVIAR_PIX_REVISAO}
    Clicar no botao                         ${PIX_BTN_ENVIAR_PIX_REVISAO} 
    Verificar se elemento está visível      ${PIX_LBL_SENHA}
    Inserir texto                           ${PIX_LBL_SENHA}        ${senha} 
     
Então não consigo realizar meu agendamento PIX
    [Arguments]          ${mensagem}
    Wait Until Page Does Not Contain Element    ${PIX_BTN_TOKEN_LOADING}    timeout=${TIMEOUT}
    Sleep    10s
    Wait Until Page Does Not Contain Element    ${ESTAMOS_ENVIANDO_SEU_PIX}    timeout=${TIMEOUT}
    Validar mensagem     ${mensagem}

Então vejo a mensagem de senha incorreta
    [Arguments]          ${mensagem}
    Validar mensagem     ${mensagem}

Então vejo a mensagem
    [Arguments]          ${mensagem}
    Validar mensagem     ${mensagem}
    
E digito a senha
    [Arguments]         ${senha}    
    Verificar se elemento está visível      ${PIX_LBL_SENHA}
    Inserir texto                           ${PIX_LBL_SENHA}        ${senha} 

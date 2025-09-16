*** Settings ***
Resource    ../resources/base.robot
 
*** Keywords ***

###DADO
Dado que cliente acessa o menu lateral
    [Arguments]                              ${cpf}      ${senha}
    Logar no app             ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral

Dado que cliente acessa o menu lateral com token ativo
    [Arguments]     ${cpf}      ${senha}
    Logar no app validando Token SMS     ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral

Dado que estou na home do aplicativo
    [Arguments]     ${cpf}      ${senha}
    Logar no app    ${cpf}      ${senha}

Dado que estou na home do aplicativo com token ativo
    [Arguments]     ${cpf}      ${senha}
    Logar no app validando Token SMS    ${cpf}      ${senha}

Dado que o cliente clica em compartilhar no menu lateral
    [Arguments]     ${cpf}      ${senha}
    Logar no app    ${cpf}      ${senha}
    Clicar no botao    ${HOME_BTN_MENU}
    Clicar no botao    ${HOME_BTN_COMPARTILHAR_CONTA}

###QUANDO
Quando o cliente acessa o menu lateral
    Acessar menu lateral

Quando o cliente clica em "${opcao}" da home
    Selecionar a opcao    ${opcao}

Quando o cliente clica em Minhas configurações
    sleep    5
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_MINHA_CONFIG}
    Clicar no elemento    ${HOME_BTN_MINHA_CONFIG}

Quando o cliente clica em "minha conta"
    sleep    5
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_MINHA_CONTA}
    Clicar no elemento    ${HOME_BTN_MINHA_CONTA}

Quando o cliente clica em "cartao de credito consignado"
    sleep    5
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}
    Clicar no elemento    ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}
    
Quando o cliente clica em "emprestimo"
    sleep    5
    Swipe para validar elemento     50     50     50    10  1000     ${HOME_BTN_EMPRESTIMO}
    Clicar no elemento    ${HOME_BTN_EMPRESTIMO}
    
Quando o cliente clica em Ajuda
    sleep    5
    Swipe para validar elemento     70     50     50    10  1000      ${HOME_BTN_AJUDA}
    Clicar no elemento    ${HOME_BTN_AJUDA}

Quando o cliente clica em trazer dinheiro
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_TRAZER_DINHEIRO}

Quando o cliente clica em abra sua conta bmg empresa
    sleep    5
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_ABRA_SUA_CONTA_BMG_EMP}
    Clicar no elemento    ${HOME_BTN_ABRA_SUA_CONTA_BMG_EMP} 

Quando o cliente clica em cartao de credito consignado
    sleep    5
    Swipe para validar elemento     50     50     50    10  1000      ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}
    Clicar no elemento    ${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}

Quando o cliente clica em Alterar dados pessoais 
    ${elemento}            CONTAINS_TEXT    Alterar dados pessoais
    Clicar no botao        ${elemento}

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
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_PLANO_BENEFICIOS}

Quando o cliente clica em Loja Virtual Bmg
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_LOJA_VIRTUAL}

Quando o cliente clica em botao Mgm Chip
    Verificar se elemento está visível       ${HOME_BTN_VER_EXTRATO} 
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_BMG_CHIP}

Quando o cliente clica em Segurança
    sleep    5
    Swipe para encontrar elemento            70     50     50    10  1000     ${HOME_TEXTVIEW_SEGURANCA}
    Swipe Up to element   ${HOME_BTN_DICAS_DE_SEGURANCA}
    Clicar no elemento    ${HOME_BTN_DICAS_DE_SEGURANCA}

Quando o cliente clica em Imposto de Renda
    Swipe para encontrar elemento            70     50     50    10  1000     ${HOME_BTN_INFORMES}
    Swipe Up to element    ${HOME_TEXT_VIEW_IMPOSTO_RENDA}
    Clicar no elemento     ${HOME_TEXT_VIEW_IMPOSTO_RENDA}

Quando o cliente clica em Extratos consolidados
    Swipe para encontrar elemento            70     50     50    10  1000     ${HOME_BTN_INFORMES}
    Swipe Up to element    ${HOME_BTN_EXTRATO_CONSOLIDADO}
    Clicar no elemento     ${HOME_BTN_EXTRATO_CONSOLIDADO}

Quando o cliente clica em configurar biometria
    Swipe para encontrar elemento            70     50     50    10  1000     ${HOME_BTN_MINHA_CONFIG}
    Swipe Up to element    ${HOME_BTN_CONF_BIOMETRIA}
    Clicar no elemento     ${HOME_BTN_CONF_BIOMETRIA}

Quando o cliente clica em meus limites de Pix
    Sleep    5
    Swipe para encontrar elemento           70     50     50    10  1000     ${HOME_BTN_MINHA_CONFIG}
    Swipe para baixo
    Clicar no elemento    ${HOME_BTN_CONF_LIMITES}
    Clicar no elemento    ${HOME_BTN_CONF_LIMITES_PIX}

Quando o cliente clica em Revisar meus dados
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_MINHA_CONFIG}
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_CONF_REVISAR_MEUS_DADOS}

Quando o cliente clica em Configurar minhas notificações
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_MINHA_CONFIG}
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_CONFIGURAR_NOTIFICACOES}

Quando o cliente clica em fale com o BMG
    sleep    5
    Swipe para validar elemento     50     50     50    10  1000     ${HOME_BTN_FALE_COM_BMG} 
    Clicar no elemento    ${HOME_BTN_FALE_COM_BMG}

Quando o cliente clica em Informes
    Swipe para validar elemento     50     50     50    10  1000     ${HOME_BTN_INFORMES}    
    Clicar no elemento    ${HOME_BTN_INFORMES}

Quando o cliente clica em Poupa pra mim
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_POUPA_PARA_MIM}

Quando o cliente clica em Configurações da Conta
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_MINHA_CONFIG}
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_CONFIGURACOES_CONTA}

Quando o cliente clica em Encerramento da Conta
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_MINHA_CONFIG}
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_ENCERRAMENTO_CONTA}

Quando o cliente clica em Acesso rápido
    Clicar no botao    ${HOME_BTN_ACESSO_RAPIDO}

Quando o cliente clica em Meu cashback
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_MEU_CASHBACK}

Quando o cliente clica em botao Bmg Chip
    Verificar se elemento está visível       ${HOME_BTN_VER_EXTRATO} 
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_BMG_CHIP}

Quando o cliente clica em Duvidas frequentes
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_AJUDA}
    Swipe para encontrar elemento    25    80    25    20    500    ${HOME_BTN_DUVIDAS_FREQUENTES}

###ENTAO
Então deve ser direcionado para recarga de celular
    Pular walkthrough se presente na tela
    Verificar se elemento está visível    ${HOME_TEXTVIEW_RECARGA_CELULAR}

Então deve ser direcionado para tela pix
    Pular Ir para Pix
    Verificar se elemento está visível    ${HOME_TEXTVIEW_PIX}

Então deve ser direcionado para tela de extrato
    Verificar se elemento está visível    ${HOME_TEXTVIEW_EXTRATO}

Então deve abrir novo menu pagar
    Verificar se elemento está visível    ${HOME_TEXTVIEW_PAGAR_CONTA}

Então deve ser direcionado para tela de transferencia
    Verificar se elemento está visível    ${HOME_TEXTVIEW_TRANSFERENCIA}
    
Então deve ser direcionado para tela debito automatico
    Verificar se elemento está visível    ${HOME_TEXTVIEW_DEBITO_AUTOMATICO}
    
Então deve ser direcionado para tela sacar dinheiro
    Verificar se elemento está visível    ${HOME_TEXTVIEW_SAQUE_PELO_APP}

Então deve ser direcionado para tela de ver comprovantes
    Verificar se elemento está visível    ${HOME_TEXTVIEW_COMPROVANTES}

Então deve ser direcionado para tela de open finance
    Verificar se elemento está visível    ${HOME_TEXTVIEW_MELHORE_ANALISE}

Então deve ser direcionado para tela de sua conta bmg empresa
    Verificar se elemento está visível    ${HOME_TEXTVIEW_ABERTURA_CONTA_PJ}

Então deve ser direcionado para tela cartao de credito consignado
    Verificar se elemento está visível    ${HOME_TEXTVIEW_CARTAO}

Então deve visualizar seus dados pessoais 
    Swipe para validar o texto na tela    50   70    50    10     1000    CPF
    Swipe para validar o texto na tela    50   70    50    10     1000    Endereço
    Swipe para validar o texto na tela    50   70    50    10     1000    Telefone
    Swipe para validar o texto na tela    50   70    50    10     1000    Whatsapp


Então deve visualizar a tela de alterar email
    Clicar no botao                       ${HOME_BTN_ALTERAR_EMAIL}
    Verificar se elemento está visível    ${HOME_INPUT_ALTERAR_EMAIL}
    Verificar se elemento está visível    ${HOME_INPUT_CONFIRMAR_EMAIL}
    Verificar se elemento está visível    ${HOME_BTN_SALVAR_ALTERACOES}

Então deve alterar seu telefone
    [Arguments]              ${mensagem}
    ${TELEFONE_ALEATORIO}    FakerLibrary.Numerify   11 9########
    Clicar no botao          ${HOME_TEXTVIEW_ALTERAR_TELEFONE} 
    Limpar texto do campo    ${HOME_INPUT_ALTERAR_TELEFONE} 
    Limpar texto do campo    ${HOME_INPUT_CONFIRMAR_TELEFONE}
    Inserir texto            ${HOME_INPUT_ALTERAR_TELEFONE}     ${TELEFONE_ALEATORIO} 
    Inserir texto            ${HOME_INPUT_CONFIRMAR_TELEFONE}   ${TELEFONE_ALEATORIO} 
    Clicar no botao          ${HOME_BTN_SALVAR_ALTERACOES}
    Validar token home       ${mensagem}

Então deve alterar seu endereço
    [Arguments]                          ${cep}         ${mensagem}    
    ${NUMERO_ALEATORIO}                  FakerLibrary.Numerify   ###
    Clicar no botao                      ${HOME_TEXTVIEW_ALTERAR_ENDERECO} 
    Limpar texto do campo                ${HOME_INPUT_CEP}
    Limpar texto do campo                ${HOME_INPUT_NUMERO_ENDERECO}
    Inserir texto                        ${HOME_INPUT_CEP}                  ${cep} 
    Inserir texto                        ${HOME_INPUT_NUMERO_ENDERECO}      ${NUMERO_ALEATORIO}
    Clicar no botao                      ${HOME_BTN_SALVAR_ALTERACOES}
    Validar token home                   ${mensagem}

Então deve ser direcionado para tela minha conta
    Sleep    2
    Verificar se elemento está visível    ${HOME_BTN_MINHA_CONTA}
    Verificar se elemento está visível    ${HOME_TEXTVIEW_VOLTAR}

Então deve ser direcionado para tela de emprestimo
    Verificar se elemento está visível    ${HOME_BTN_EMPRESTIMO}

Então deve retornar opções de minhas configurações
    Verificar se elemento está visível    ${HOME_BTN_CONFIGURACOES_CONTA}

Então deve retornar opção de ajuda
    Verificar se elemento está visível    ${HOME_BTN_DUVIDAS_FREQUENTES}

Então deve ser direcionado para tela de Planos de benefícios
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXTVIEW_PLANO_BENEFICIOS} 
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Loja Virtual Bmg
    [arguments]    ${mensagem}
    Wait Until Element Is Visible             ${HOME_TEXTVIEW_LOJA_VIRTUAL}       
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Mgm Chip
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXTVIEW_BMG_CHIP} 
    Page Should Contain Text                  ${mensagem}
 
Então deve ser direcionado para tela de Dicas de Segurança
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_BTN_DICAS_DE_SEGURANCA}
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Imposto de Renda
    [arguments]    ${mensagem}
    Swipe Up to element                       ${HOME_TEXT_IMPOSTO_DE_RENDA}
    Verificar se elemento está visível        ${HOME_TEXT_IMPOSTO_DE_RENDA}
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Extratos consolidados
    [arguments]    ${mensagem}
    Swipe Up to element                       ${HOME_TEXT_TITULO_EXTRATO_CONSOLIDADO}
    Verificar se elemento está visível        ${HOME_TEXT_TITULO_EXTRATO_CONSOLIDADO}
    Page Should Contain Text                  ${mensagem}

Então deve conseguir Alterar ou Cadastrar seu whatsapp    
    ${TELEFONE_ALEATORIO}    FakerLibrary.Numerify   11 9########
    Validar fluxo cadastrar/alterar whatsapp         ${TELEFONE_ALEATORIO}
  
Então deve ser direcionado para tela de configurar biometria 
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXT_CONFIG_BIOMETRIA} 
    Page Should Contain Text                  ${mensagem}
 
Então deve ser direcionado para tela de meus limites de Pix
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXT_TITULO_LIMITES_PIX} 
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para tela de Revisar meus dados
    Verificar se elemento está visível        ${HOME_TXT_MINHAS_INFORMACOES}

Então sou redirecionado para a duda
    Wait Until Page Contains Element      ${ONBOARDING_TITULO_DUDA}    ${TIMEOUT}

Então sou redirecionado para a tela via whatsapp
    Verificar se elemento está visível    ${HOME_TEXTVIEW_WHATSAPP} 

Então sou redirecionado para a tela central relacionamento
    Verificar se elemento está visível    ${HOME_TEXTVIEW_CENTRAL_RELACIONAMENTO} 

Então deve ser apresentado os canais de atendimento
    Verificar se elemento está visível    ${HOME_BTN_FALE_DUDA}   
    Verificar se elemento está visível    ${HOME_BTN_VIA_WHATSAPP} 
    Verificar se elemento está visível    ${HOME_BTN_POR_TELEFONE}  

Então deve ser apresentado as opções de informes
    Swipe Up to element                   ${HOME_TEXT_VIEW_IMPOSTO_RENDA}
    Verificar se elemento está visível    ${HOME_TEXT_VIEW_IMPOSTO_RENDA}
    Verificar se elemento está visível    ${HOME_BTN_EXTRATO_CONSOLIDADO}

Então deve ser direcionado para a tela de Poupa pra mim
    Verificar se elemento está visível    ${HOME_BTN_ADERIR}

Então deve ser direcionado para a tela de Atualização cadastral
    Verificar se elemento está visível    ${HOME_TXT_DADOS_PESSOAIS}

Então deve ser direcionado para a tela de Acesso rápido
    Swipe para validar elemento    25    80    25    20    500    ${HOME_TEXTVIEW_RECARREGAR_CELULAR}

Então deve ser direcionado para a tela de Trazer dinheiro
    Wait Until Page Contains    ${home.mensagem.trazer_dinheiro}

Então deve ser direcionado para tela de Planos de benefícios pela home
    Wait Until Page Contains    ${home.mensagem.plano_atual}

Então deve ser direcionado para a tela de adesão do Poupa pra mim
    Pular walkthrough e validar o elemento    ${DUDA_BTN_TERMO_ADESAO}
    Verificar se elemento está visível    ${PIX_BTN_CONTINUAR}

Então deve ser direcionado para a tela de Meu cashback
    Pular walkthrough e validar o elemento    ${HOME_TXT_CASHBACK_A_RECEBER}

Então deve ser direcionado para a tela de Loja virtual Bmg
    Pular walkthrough e validar o elemento    ${HOME_BTN_LOJA_VIRTUAL}

Então deve ser direcionado para a tela de Alterar dados pessoas
    Verificar se elemento está visível    ${HOME_TXT_DADOS_PESSOAIS}

Então deve ser direcionado para a tela de Configurar minhas notificações
    Verificar se elemento está visível    ${HOME_TXT_MSG_TRANSACIONAIS}

Então deve ser direcionado para tela de Bmg Chip
    [arguments]    ${mensagem}
    Verificar se elemento está visível        ${HOME_TEXTVIEW_BMG_CHIP} 
    Page Should Contain Text                  ${mensagem}

Então deve ser direcionado para a tela de Duvidas frequentes
    Wait Until Page Contains    ${home.mensagem.duvidas_frequentes}

Então deve ser direcionado para a tela de Cancelamento de conta
    Verificar se elemento está visível    ${HOME_TELA_CANCELAMENTO_CONTA}

Então deve ser direcionado para a tela de Compartilhamento
    Verificar se elemento está visível    ${HOME_TXT_TELA_COMPARTILHAMENTO}

###E
E clica em Atualização cadastral
    Clicar no botao    ${HOME_BTN_ATUALIZACAO_CADASTRAL}

E clica na opção “Aderir"
    Clicar no botao    ${HOME_BTN_ADERIR}

E clica em Alterar dados pessoas
    Clicar no botao    ${HOME_BTN_ALTERAR_DADOS_PESSOAIS}


CONTAINS_TEXT
    [Arguments]    ${text}
    [Return]    xpath=//*[contains(@value,'${text}')]

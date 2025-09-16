*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que informei meu CPF na tela de identificação
    [Arguments]             ${cpf}
    Abrir a tela de login
    Verificar se elemento está visível    ${LOGIN_BTN_ENTRAR}
    Clicar no botao com sleep             ${LOGIN_BTN_ENTRAR}    1s
    Inserir cpf      ${cpf}

Dado que seleciono a opcao de "${opcao}" ao logar 
    [Arguments]             ${cpf}
    Abrir a tela de login
    Verificar se elemento está visível    ${LOGIN_BTN_ENTRAR}
    Clicar no botao com sleep             ${LOGIN_BTN_ENTRAR}    1s
    Inserir cpf      ${cpf}
    ${el_esqueci_senha}=    ELEMENT_BY_TEXT    ${opcao}
    Clicar no botao    ${el_esqueci_senha}

Dado que acessei o APP
    Abrir a tela de login

Dado que estou na home de abra sua Conta
    Abrir a tela de login
    Verificar se elemento está visível    ${HOME_BTN_ABRA_SUA_CONTA}
    Clicar no botao com sleep             ${HOME_BTN_ABRA_SUA_CONTA}    1s

Dado que estou na home do aplicativo autenticado por "${autenticacao}" após gerar boleto de pagamento "${dia_pagamento}" de R$"${valor}"
    [Documentation]    Realiza geracao de boleto, e direciona ate a home do app | @param: texto | @EX: $autenticacao = token cartao - token sms, $dia_pagamento = em dia - futuro, $valor= 2.00  
    [Arguments]    ${cpf}    ${senha}    ${cvv}=${null}
    Gerar boleto pagamento "${dia_pagamento}" de R$"${valor}" para beneficiario "${cpf}"
    IF    '${autenticacao}' == 'token sms'
        Logar no app validando Token SMS   ${cpf}    ${senha}
    ELSE
        Logar no app validando Token CVV   ${cpf}    ${senha}    ${cvv}
    END


###QUANDO
Quando realizo o login com usuário cartão ativo
    [Arguments]    ${cpf}    ${senha}
    Fazer login    ${cpf}    ${senha}

Quando informo um CPF ja cadastrado
    [Arguments]             ${cpf}
    Inserir cpf      ${cpf}

Quando insiro uma nova senha
    Verificar se o texto está visível    Esqueci a senha
    Swipe Up to element    ${LOGIN_BTN_VAMOS_COMECAR}
    clicar no botao        ${LOGIN_BTN_VAMOS_COMECAR}
    clicar no botao        ${LOGIN_BTN_ENVIAR_CODIGO}
    Inserir token SMS
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    ${el_continuar}=    ELEMENT_BY_TEXT    Continuar
    Clicar no botao    ${el_continuar}
    Verificar se o texto está visível    Cadastre a senha eletrônica
    ${valor}=    Numerify    text=######
    Inserir texto    ${SEGURANCA_INPUT_SENHA}    ${valor}
    Clicar no botao    ${el_continuar}
    Verificar se o texto está visível    Redigite sua senha
    Inserir texto    ${SEGURANCA_INPUT_SENHA}    ${valor}
    Clicar no botao    ${el_continuar}
    Verificar se o texto está visível    Nova senha cadastrada com sucesso
    ${el_minha_conta}=    ELEMENT_BY_TEXT    Ir para minha conta
    Clicar no botao    ${el_minha_conta}
    

Quando finalizo o fluxo de agendamento de pagamentos validando o 3º fator
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    ${elemento}=    ELEMENT_BY_TEXT_AND_PRECEDING_SIBLING_BY_NAME    No vencimento    ckb__hoje
    Swipe para encontrar elemento    50     70     50    10    1000   ${elemento}
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONFIRMAR_AGENDAMENTO}
    Validar 3º fator com sucesso

Quando realizo um agendamento de transferência com valor para "${fator}" o 3º fator
    [Documentation]    Realiza transferencia ativando ou nao o terceiro fator mediante ao valor informado | @param: texto | @EX: ativar ou nao ativar
    IF    '${fator}' == 'ativar'
        Agendar valor transferencia  ${transferencia.valor_3fator}
    ELSE IF    '${fator}' == 'nao ativar'
        ${valor}=    Numerify    text=$$,##
        Agendar valor transferencia   ${valor}
    END

Quando realizo uma transferência com valor para "${fator}" o 3º fator
    [Documentation]    Realiza transferencia ativando ou nao o terceiro fator mediante ao valor informado | @param: texto | @EX: ativar ou nao ativar
    IF    '${fator}' == 'ativar'
        Realizar transferencia    ${transferencia.valor_3fator}
    ELSE IF    '${fator}' == 'nao ativar'
        ${valor}=    Numerify    text=$$,##
        Realizar transferencia   ${valor}
    END
    
Quando realizo transferência com valor para ativar o 3º fator
    Realizar transferencia    ${transferencia.valor_3fator_655}

Quando finalizo o fluxo de agendamento de pagamentos com cartao
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    ${elemento}=    ELEMENT_BY_TEXT_AND_PRECEDING_SIBLING_BY_NAME    No vencimento    ckb__hoje
    Swipe para encontrar elemento    50     70     50    10    1000   ${elemento}
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONFIRMAR_AGENDAMENTO}
    Inserir senha cartão

Quando o cliente finaliza a transacao
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}

###E
E digita a senha errada
    Digitar a senha    @{caracteres_senha_errada}

E digito a senha eletronica
    Digitar a senha    @{caracteres_senha}

E digito a senha do cartao
    Digitar a senha    @{caracteres_senha_cartao}
    
E edito a transferencia para o valor de R$"${valor}"
    Verificar se elemento está visível         ${HOME_BTN_VER_EXTRATO}
    Acessar menu lateral
    Selecionar a opcao    Minha Conta
    Selecionar a opcao    Ver agendamentos
    Selecionar a transferencia agendada
    Selecionar a opcao    EDITAR AGENDAMENTO
    Realizar agendamento de transferencia    ${valor}

E o botão “Vamos começar!” estará habilitado
    Verificar se elemento está visível    ${SEGURANCA_BTN_VAMOS_COMECAR}

E informo uma senha igual a que está cadastrada
    Ativar token sms - Esqueci minha senha
    Inserir senha eletrônica
    Clicar no botao                            ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR} 
    Inserir senha eletrônica
    Clicar no botao                            ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}

E redigito a senha diferente da informada
    Ativar token sms - Esqueci minha senha
    Inserir senha eletrônica
    Clicar no botao                            ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}
    Verificar se elemento está visível         ${TOKEN_BTN_TECLA_1}
    Repeat Keyword    6    Click Element       ${TOKEN_BTN_TECLA_1}

E digito a senha não respeitando as regras
    Ativar token sms - Esqueci minha senha
    Verificar se elemento está visível         ${TOKEN_BTN_TECLA_1}
    Repeat Keyword    6    Click Element       ${TOKEN_BTN_TECLA_1}

E o botão continuar ficará desabilitado
    [Arguments]                          ${mensagem}
    Clicar no botao                      ${FECHAR_TECLADO}
    Clicar no botao                      ${BOLETO_BTN_CODIGO_BARRAS_CONTINUAR}
    Verificar se o texto está visível    ${mensagem} 

E valido o 3º fator com sucesso
    Validar 3º fator com sucesso

E valido o 3º fator com cartao
    Inserir senha cartão

E valido a mensagem de senha invalida e tento novamente
    Validar mensagem    Senha não é válida.
    ${botao}=    ELEMENT_BY_TEXT    Tentar novamente
    Clicar no botao    ${botao}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}

###ENTAO
Então é apresentado o modal com as mensagens
    [Arguments]    @{mensagens}
    ${element}=    ELEMENT_BY_TEXT    ${mensagens}[0]
    Verificar se elemento está visível    ${element}
    ${status}=    Validar se algum dos textos esta presente na tela    @{mensagens}
    IF    '${status}' == '${False}'
        Fail    Texto nao encontrado na tela
    END

Então o sistema exibe a modal informativo “Ativar token”
    Verificar se elemento está visível    ${SEGURANCA_TXT_ATIVAR_TOKEN} 

Então irá exibir uma modal informando que já é um cliente
    Verificar se elemento está visível    ${SEGURANCA_TXT_JA_E_CLIENTE}    
    Verificar se elemento está visível    ${SEGURANCA_BTN_ACESSAR_MINHA_CONTA}

Então apresentará uma mensagem informando que a senha é inválida
    Verificar se o texto está visível    ${seguranca.mensagem.erro_cadastro_senha} 

Então a regra correspondente ficará com a label em vermelho
    Verificar se o texto está visível    ${seguranca.mensagem.mesma_senha} 

Então a regra correspondente ficará com a label em vermelho - números iguais
    Verificar se o texto está visível    ${seguranca.mensagem.senha_numeros_iguais} 

Então valido a mensagem
    [Arguments]    ${mensagem}
    Validar mensagem    ${mensagem}

Então devo concluir o agendamento com sucesso
    Verificar se o texto está visível    Pronto! Boleto agendado

Então sou direcionado para a tela com o texto "${opcao}"
    Verificar se o texto está visível    ${opcao}
*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que estou na home do aplicativo com o token ativo
    [Arguments]            ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Seguir para o token
    Inserir token SMS    4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Pular duda
    Validar que estou logado

Dado que estou na home do aplicativo com o token cvv ativo
    [Arguments]    ${cpf}    ${senha}    ${cvv}
    Logar no app validando Token CVV    ${cpf}    ${senha}    ${cvv}

Dado que o CPF informado já possui conta
    Abrir a tela de login
    Clicar no botao                    ${HOME_BTN_ABRA_SUA_CONTA}

Dado que acessei o fluxo "esqueci a senha" com um usario sem cartão ativo
    [Arguments]                        ${cpf}    ${senha}
    Seguir para esqueci a senha        ${cpf}    ${senha}
    Clicar no botao                    ${SEGURANÇA_VAMOS_COMEÇAR} 
    Clicar no botao                    ${SEGURANÇA_COMEÇAR}

Dado que o CPF informado nao possui conta
    Abrir a tela de login
    Clicar no botao                     ${HOME_BTN_ABRA_SUA_CONTA}

Dado que o usuário tenha um cartão ativo
    [Arguments]                         ${cpf}
    Abrir a tela de login
    Clicar no botao                     ${HOME_BTN_ENTRAR}
    Inserir cpf                         ${cpf}
    Clicar no botao                     ${HOME_BTN_ESQUECI_MINHA_SENHA}
    Clicar no botao                     ${LOGIN_BTN_VAMOS_COMECAR}

Dado que acessei a tela "Transferencia" com cartão ativo
    [Arguments]    ${cpf}    ${senha}    ${CVV}
    Logar no app com cartão ativo    ${cpf}    ${senha}    ${CVV}
    Acessar Transferências da tela Home

Dado que o usuário nao tem um cartão ativo
    [Arguments]                         ${cpf}
    Abrir a tela de login
    Clicar no botao                     ${HOME_BTN_ENTRAR}
    Inserir cpf                         ${cpf}
    Clicar no botao                     ${HOME_BTN_ESQUECI_MINHA_SENHA}
    Clicar no botao                     ${LOGIN_BTN_VAMOS_COMECAR}

Dado que o usuário não esteja com token e cartao ativo
    Dado que o usuário tenha um cartão ativo    ${seguranca.cpf_ct005}
    Clicar no botao                     ${HOME_BTN_ABRA_SUA_CONTA}

Dado que estou na home do aplicativo após gerar boleto de pagamento em dia de R$650,00
    [Arguments]    ${cpf}    ${senha}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Set Variable    650.00
    Gerar fatura de cartão pela API    ${valor}    ${data}    ${data}    ${cpf}
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}
    Logar no app validando Token SMS resumido   ${cpf}    ${senha}

Dado que estou na home do aplicativo após gerar boleto de pagamento futuro
    [Arguments]    ${cpf}    ${senha}    ${valor_boleto}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${data_vencimento}=    Pegar próximo dia útil
    ${valor}=    Set Variable    ${valor_boleto}
    Gerar fatura de cartão pela API    ${valor}    ${data_vencimento}    ${data}    ${cpf}
    Set Global Variable    ${valor}
    Logar no app validando Token SMS resumido   ${cpf}    ${senha}

Dado que estou na home do aplicativo após gerar boleto de pagamento futuro com token cvv
    [Arguments]    ${cpf}    ${senha}    ${valor_boleto}    ${cvv}
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${data_vencimento}=    Pegar próximo dia útil
    ${valor}=    Set Variable    ${valor_boleto}
    Gerar fatura de cartão pela API    ${valor}    ${data_vencimento}    ${data}    ${cpf}
    Set Global Variable    ${valor}
    Logar no app validando Token CVV    ${cpf}    ${senha}    ${cvv}

###QUANDO
Quando efetuo uma transacao maior que o permitido no limite diario
    Verificar se elemento está visível    ${BTN_PAGAR_TELA_INICIAL}
    Clicar no botao    ${BTN_PAGAR_TELA_INICIAL}
    Sleep    10s
    Verificar se elemento está visível    ${PAGAR_BTN_TRANSFERIR_DINHEIRO}
    Clicar no botao    ${PAGAR_BTN_TRANSFERIR_DINHEIRO}
    Clicar no botao    ${PAGAR_BTN_OUTRA_CONTA}
    Clicar no botao    ${PAGAR_SELECIONAR_BANCO}
    Clicar no botao    ${PAGAR_BANCO_SELECIONADO}
    Verificar se elemento está visível    ${PAGAR_INPUT_AGENCIA}
    Input Text    ${PAGAR_INPUT_AGENCIA}    ${seguranca.agencia}
    Verificar se elemento está visível    ${PAGAR_INPUT_CONTA}
    Input Text    ${PAGAR_INPUT_CONTA}    ${seguranca.conta}
    Verificar se elemento está visível    ${PAGAR_INPUT_DIGITO}
    Input Text    ${PAGAR_INPUT_DIGITO}    ${seguranca.digito}
    Clicar no botao    ${PAGAR_TITULARIDADE}
    Clicar no botao    ${PAGAR_MESMA_TITULARIDADE}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_CONTINUAR_VIA_TRANSFERENCIA}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAR_INPUT_VALOR}
    Input Text    ${PAGAR_INPUT_VALOR}    ${seguranca.valor_superior_limite_diario}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_CONFIRMAR_TRANSFERENCIA}

Quando acesso a opção Abra sua conta informando o CPF
    [Arguments]                         ${cpf}
    preenche cadastro cpf               ${cpf}

Quando acesso a opção Abra sua Conta informando o CPF invalido
    [Arguments]                         ${cpf}
    preenche cadastro cpf               ${cpf}

Quando visualizo a tela para informar a senha e insiro as informacoes
    Verificar se elemento está visível    ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao                       ${LOGIN_BTN_ENVIAR_CODIGO}
    Verificar se elemento está visível    ${TOKEN_INPUT_SENHA}
    Clicar no botao                       ${TOKEN_INPUT_SENHA}
    Press Keycode    8
    Press Keycode    12
    Press Keycode    16
    Press Keycode    10
    Verificar se elemento está visível    ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}

Quando visualizo a tela para informar o cvv e informo o cvv valido
    Verificar se elemento está visível    ${LOGIN_BTN_ENVIAR_CODIGO}
    Clicar no botao                       ${LOGIN_BTN_ENVIAR_CODIGO}
    Input Text                            ${TOKEN_INPUT_cvv}    ${seguranca.cvv_ct008}
    Clicar no botao                       ${BTN_CONTINUAR_CVV}

Quando o aceite do termo não tenho sido dado anteriormente apresentando o modal Vamos Comecar
    Então vejo a mensagem                 ${mensagem.check_box_uso_imagem}

Quando digito as senhas não respeitando as regras
    Repeat Keyword    2    digitar senha nova senha incorreta 

Quando redigito a senha diferente da informada
    Clicar no botao                        ${SEGURANCA_CAMPO_DIGITAR_SENHA}
    Press Keycode    8 
    Press Keycode    12  
    Press Keycode    16
    Press Keycode    10  
    Press Keycode    12  
    Press Keycode    14
    Press Keycode    66   
    Clicar no botao                        ${SEGURANCA_BTN_CONTINUAR_ESQUECI_SENHA}
    Sleep    2
    Clicar no botao                        ${SEGURANCA_CAMPO_DIGITAR_SENHA}
    Press Keycode    8 
    Press Keycode    12  
    Press Keycode    16
    Press Keycode    10  

Quando digito uma senha fora do padrão
    Verificar se elemento está visível com tempo de espera    ${SEGURANCA_TXT_SELF_VALILDADA}    120s
    Clicar no botao    ${HOME_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao    ${SEGURANÇA_COMEÇAR}
    Clicar no botao    ${SEGURANCA_CAMPO_DIGITAR_SENHA} 
    Sleep    1s
    Press Keycode    11
    Press Keycode    11
    Press Keycode    11
    Press Keycode    11
    Press Keycode    11
    Press Keycode    11
    Verificar se elemento está visível    ${HOME_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao    ${HOME_BTN_CONTINUAR_VALIDACAO_CVV}
    Press Keycode    8


Quando valido o CVV do cartão
    Verificar se elemento está visível    ${LOGIN_BTN_ENVIAR_CODIGO}
    Clicar no botao                       ${LOGIN_BTN_ENVIAR_CODIGO}
    Input Text                            ${TOKEN_INPUT_cvv}    ${seguranca.cvv_ct008}
    Clicar no botao                       ${BTN_CONTINUAR_CVV}
Quando Transferir valor aleatório para outra conta    # PRECISA JÁ ESTAR COM TOKEN VALIDADO
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}
    Preencher dados bancários outra conta    ${banco}    ${agencia}    ${conta}    ${digito}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor aleatório e finalizar transferência

Quando finalizo o fluxo de pagamentos validando o 3º fator
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
    Swipe para encontrar elemento    50    80    50    20    500    ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    Validar 3º fator com sucesso

Quando finalizo o fluxo de agendamento validando o 3º fator
    Clicar no botao    ${PAGAR_BTN_TRANSFERIR_DINHEIRO}
    Clicar no botao    ${PAGAR_SELECIONAR_BANCO}
    Verificar se elemento está visível    ${PAGAR_INPUT_PESQ_BANCO}
    Input Text         ${PAGAR_INPUT_PESQ_BANCO}    ${mensagem.pesquisa_banco_bmg}
    Clicar no botao    ${PAGAR_SELEC_BANCO_BMG}
    Verificar se elemento está visível    ${PAGAR_INPUT_AGENCIA}
    Input Text    ${PAGAR_INPUT_AGENCIA}    ${seguranca.ag}
    Input Text    ${PAGAR_INPUT_CONTA}    ${seguranca.conta}
    Input Text    ${PAGAR_INPUT_DIGITO}    ${seguranca.digito}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_AGENDAR}
    Agendar transferencia proximo dia util
    Verificar se elemento está visível    ${PAGAR_INPUT_VALOR}
    Input Text    ${PAGAR_INPUT_VALOR}      ${seguranca.valor}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_CONFIRMAR_TRANSFERENCIA}
    Validar 3º fator com sucesso

Quando finalizo o fluxo de transferencia validando o 3º fator
    Clicar no botao    ${PAGAR_BTN_TRANSFERIR_DINHEIRO}
    Clicar no botao    ${PAGAR_SELECIONAR_BANCO}
    Verificar se elemento está visível    ${PAGAR_INPUT_PESQ_BANCO}
    Input Text         ${PAGAR_INPUT_PESQ_BANCO}    ${mensagem.pesquisa_banco_bmg}
    Clicar no botao    ${PAGAR_SELEC_BANCO_BMG}
    Verificar se elemento está visível    ${PAGAR_INPUT_AGENCIA}
    Input Text    ${PAGAR_INPUT_AGENCIA}    ${seguranca.ag}
    Input Text    ${PAGAR_INPUT_CONTA}    ${seguranca.conta}
    Input Text    ${PAGAR_INPUT_DIGITO}    ${seguranca.digito}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Verificar se elemento está visível    ${PAGAR_INPUT_VALOR}
    Input Text    ${PAGAR_INPUT_VALOR}      ${seguranca.valor}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_CONFIRMAR_TRANSFERENCIA}
    Validar 3º fator com sucesso

Quando finalizo o fluxo de agendamento de pagamentos validando o 3º fator
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    70    50    10    1000   ${PAGAMENTOS_CHKBOX_VENCIMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
    Swipe para encontrar elemento    50    80    50    20    500     ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    Validar 3º fator com sucesso

Quando finalizo o fluxo de agendamento de pagamentos com cartao
    Acessar pagar conta com código de barras
    ${response_json}=      Set Variable  ${response.json()}
    ${linha_digitavel}=    Set Variable  ${response_json['linha_digitavel']}
    Inserir código de barras e continuar    ${linha_digitavel}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_DETALHE_TITULO}
    Swipe para encontrar elemento    50    70    50    10    1000   ${PAGAMENTOS_CHKBOX_VENCIMENTO}
    Swipe para encontrar elemento    50    80    50    20    500    ${BOLETO_BTN_CONTINUAR_PAGAMENTO}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_CONFIRME_DADOS}
    Swipe para encontrar elemento    50    80    50    20    500     ${PAGAMENTOS_BTN_CONFIRMAR_PAGAMENTO}
    Verificar se elemento está visível    ${TOKEN_DIGITAR_SENHA_CARTAO}
    Inserir senha cartão

Quando finalizo o fluxo de agendamento de transferência com cartão ativo
    Clicar no botao    ${PAGAR_BTN_TRANSFERIR_DINHEIRO}
    Clicar no botao    ${PAGAR_SELECIONAR_BANCO}
    Verificar se elemento está visível    ${PAGAR_INPUT_PESQ_BANCO}
    Input Text         ${PAGAR_INPUT_PESQ_BANCO}    ${mensagem.pesquisa_banco_bmg}
    Clicar no botao    ${PAGAR_SELEC_BANCO_BMG}
    Verificar se elemento está visível    ${PAGAR_INPUT_AGENCIA}
    Input Text    ${PAGAR_INPUT_AGENCIA}    ${seguranca.ag}
    Input Text    ${PAGAR_INPUT_CONTA}    ${seguranca.conta}
    Input Text    ${PAGAR_INPUT_DIGITO}    ${seguranca.digito}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_AGENDAR}
    Agendar transferencia proximo dia util
    Verificar se elemento está visível    ${PAGAR_INPUT_VALOR}
    Input Text    ${PAGAR_INPUT_VALOR}      ${seguranca.valor}
    Clicar no botao    ${PAGAR_BTN_CONTINUAR}
    Clicar no botao    ${PAGAR_CONFIRMAR_TRANSFERENCIA}
    Verificar se elemento está visível    ${TOKEN_DIGITAR_SENHA_CARTAO}
    Inserir senha cartão

###E
E informo a resposta de uma das perguntas inválida
    Verificar se elemento está visível    ${PAGAR_CEP_ENDERECO}
    Input Text    ${PAGAR_CEP_ENDERECO}    ${seguranca.cep_invalido}
    Clicar no botao    ${PAGAR_BTN_ENVIAR}
    Verificar se elemento está visível    ${PAGAR_EMAIL_ATUAL}
    Input Text    ${PAGAR_EMAIL_ATUAL}    ${seguranca.email_invalido}
    Clicar no botao    ${PAGAR_BTN_ENVIAR}

E validei o CVV do cartão
    Verificar se elemento está visível    ${LOGIN_BTN_ENVIAR_CODIGO}
    Clicar no botao                       ${LOGIN_BTN_ENVIAR_CODIGO}
    Input Text                            ${TOKEN_INPUT_cvv}    ${seguranca.cvv_ct006}
    Clicar no botao                       ${BTN_CONTINUAR_CVV}

###ENTAO
Então exibirá uma mensagem informando que a resposta está incorreta
    Verificar se elemento está visível    ${SEGURANCA_TXT_ERRO_TRANSFERENCIA}

Então irá exibir uma modal informando que já é um cliente
    Verificar se elemento está visível    ${HOME_TXT_VOCE_JA_E_CLIENTE}
    Verificar se elemento está visível    ${HOME_BTN_ACESSAR_MINHA_CONTA}

Entao ira mostrar mensagem informando que o CPF está inválido
    Verificar se elemento está visível    ${HOME_TXT_CPF_INVALIDO}

Então exibe a tela com mensagem Cartão validado com sucesso e o botão
    Verificar se elemento está visível    ${HOME_TXT_CARTAO_VALIDADO}
    Clicar no botao                       ${HOME_BTN_CONTINUAR_VALIDACAO_CVV}
    Verificar se elemento está visível    ${HOME_TXT_CRIAR_SENHA_ELETRONICA}

Então apresenta a mensagem informando que o CVV é válido e que precisa validar a senha do cartão
    Verificar se elemento está visível    ${SEGURANCA_TXT_CVV_VALIDADO_SUCESSO}
    Verificar se elemento está visível    ${BTN_CONTINUAR_VALIDACAO_CVV}

Então é dado o aceite do termo
    Verificar se elemento está visível    ${CHECK_BOX_TERMOS_USO_IMAGEM}
    Clicar no botao                       ${CHECK_BOX_TERMOS_USO_IMAGEM}

Então é exibida a mensagem "Erro ao cadastrar sua senha"
    Verificar se elemento está visível    ${SEGURANCA_TXT_ERRO_SENHA}

Então é apresentado uma mensagem de erro ao concluir pagamento
    Verificar se elemento está visível    ${SEGURANCA_TXT_ERRO_TRANSFERENCIA}

Então é exibida a mensagem "A senha deve ser a mesma digitada anteriormente"
    Verificar se o texto está visível     ${seguranca.mensagem.redigitar_senha_incorreta}

Então é exibida a mensagem "Deve conter seis numeros"
    Verificar se elemento está visível    ${SEGURANCA_TXT_SEIS_NUMEROS}

Então exibe a tela com mensagem Cartão validado com sucesso
    Então vejo a mensagem    ${mensagem.cvv_validado_com_sucesso}
    Verificar se elemento está visível    ${BTN_CONTINUAR_VALIDACAO_CVV}

Então devo concluir o pagamento com sucesso
    Validar mensagem de conta em dia paga com sucesso

Então devo concluir o agendamento com sucesso
    Verificar se o texto está visível    ${seguranca.mensagem.boleto_agendado_sucesso}

Então devo concluir o agendamento de transferencia com sucesso
    Verificar se elemento está visível    ${SEGURANCA_TXT_AGENDAMENTO_SUCESSO}

Então devo concluir a transferencia com sucesso
    Verificar se elemento está visível    ${SEGURANCA_TXT_TRANSF_REALI_SUCESSO}
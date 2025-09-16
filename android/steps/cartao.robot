*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que estou na home de cartões
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS resumido    ${cpf}    ${senha}
    Acessar menu cartoes

Dado que estou na home de cartões sem token
    [Arguments]    ${cpf}    ${senha}
    Logar no app                             ${cpf}      ${senha}
    Acessar menu cartoes
    Swipe para baixo
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}     100s

Dado que cliente acessa o menu lateral de cartoes
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral
    Verificar se elemento está visível com tempo de espera    ${MENU_BTN_ACESSO_RAPIDO}     60s
    Swipe para baixo
    Clicar no botao    ${CARTAO_MENU_LATERAL}


Dado que estou na home de cartões com cartão ativo
    [Arguments]    ${cpf}    ${senha}    ${cvv}
    Logar no app com cartão ativo    ${cpf}    ${senha}    ${cvv}
    Acessar menu cartoes    

Dado que estou na home cashback com cartão ativo
    [Arguments]    ${cpf}    ${senha}    ${cvv}
    Logar no app com cartão ativo    ${cpf}    ${senha}    ${cvv}

Dado que estou na home de cartoes com o token ativo
    [Arguments]    ${cpf}    ${senha}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Seguir para o token
    Inserir token SMS    4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Pular duda
    Clicar no botao                          ${HOME_BTN_CARTAO}
    Validação home cartões

Dado que estou na home de cartoes com token cvv habilitado
    [Arguments]    		       ${cpf}    ${senha}    ${cvv}
    Logando no app validando Token CVV    ${cpf}    ${senha}    ${cvv}
    Clicar no botao                          ${HOME_BTN_CARTAO}
    Validação home cartões

Dado que acessei a home do cartao
    [Arguments]                              ${cpf}      ${senha}
    Logar no app                             ${cpf}      ${senha}
    Clicar no botao                          ${HOME_BTN_CARTAO}
    Validação home cartões

###QUANDO
Quando estou na tela de cvv
    Swipe para baixo
    Verificar se elemento está visível com tempo de espera    ${CARTAO_SENHA_CARTAO}    60s
    Clicar no botao    ${CARTAO_SENHA_CARTAO}
    Verificar se elemento está visível    ${TELA_ALTERE_SENHA_CARTAO}
    Clicar no botao    ${CARTAO_BTN_VAMOS_COMECAR}
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI_CVV}

Quando clicar no botão Senha do cartão
    Swipe para baixo
    Verificar se elemento está visível com tempo de espera    ${CARTAO_SENHA_CARTAO}    60s
    Clicar no botao    ${CARTAO_SENHA_CARTAO}

Quando Clicar no botão mais opções
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}      90s
    Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}

E verifico os dados da fatura atual
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_TOQUE_PARA_MOSTRAR}      90s
    Clicar no botao                                           ${CARTAO_BTN_TOQUE_PARA_MOSTRAR}
    Verificar se elemento está visível                        ${CARTAO_TXT_LIMITE_DISPONIVEL}
    Clicar no botao                                           ${CARTAO_BTN_TOQUE_PARA_ESCONDER}

Quando faço o bloqueio temorário do cartão
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    10s
    IF    '${status}' == '${true}'
        Desbloquear cartão pela Home Cartões
        Bloquear cartão
    ELSE
        Bloquear cartão
    END

Quando faço o bloqueio temorário do cartão ativando o token
    [Arguments]    ${cvv}
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    40s
    IF    '${status}' == '${true}'
        Desbloquear cartão pela Home Cartões ativando Token     ${cvv}
        Bloquear cartão
    ELSE
        Bloquear cartão ativando Token     ${cvv}
    END

Quando faço o desbloqueio do cartão ativando o token
    [Arguments]    ${cvv}
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    10s
    IF    '${status}' == '${true}'
        Desbloquear cartão pela Home Cartões ativando Token    ${cvv}
    ELSE
        Bloquear cartão ativando Token    ${cvv}
        Desbloquear cartão pela Home Cartões
    END

Quando faço o desbloqueio do cartão
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    10s
    IF    '${status}' == '${true}'
        Desbloquear cartão pela Home Cartões
    ELSE
        Bloquear cartão
        Desbloquear cartão pela Home Cartões
    END

Quando toco em continuar para senha eletronica
    Clicar no botao    ${BTN_CONTINUAR_PERSONALIZACAO}
    Verificar se elemento está visível    ${CARTAO_INPUT_NOME_GRAV_CARTAO}
    Input Text    ${CARTAO_INPUT_NOME_GRAV_CARTAO}    ${cartao.nome_gravado_cartao}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR_ENTREGA}
    Sleep    5s
    Verificar se elemento está visível      ${ENDERECO_CADASTRADO}
    Get Text        ${ENDERECO_CADASTRADO}
    Verificar se elemento está visível    ${CARTAO_BTN_CONT_SENHA_ELETRONICA}
    Clicar no botao    ${CARTAO_BTN_CONT_SENHA_ELETRONICA}

Quando clico em Já recebi meu cartão
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}     60s
    Clicar no botao    ${CARTAO_JA_RECEBI_MEU_CARTAO}

Quando clico no "Banner" do MasterCard Surpreenda
    Verificar se elemento está visível    ${CARTAO_MASTERCARD_MENU_LATERA}
    Clicar no botao    ${CARTAO_MASTERCARD_MENU_LATERA}

Quando clico no Novo Cartão
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}      70    
    Swipe para validar elemento    50    80    50    10    500    ${CARTAO_BANNER_DUDA}
    Sleep    2
    Swipe    647    800    146    780
    Sleep    2
    Swipe    647    800    146    780
    Sleep    2
    Swipe    647    800    146    780
    Sleep    2
    Swipe    647    800    146    780
    Sleep    5
    clicar por posicao    324    1128

    # Swipe    647    800    146    780
    # Sleep    5
    # clicar por posicao    


Quando acessar a tela de Alterar limite
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}    70
    Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
    Clicar no botao    ${CARTAO_BTN_AJUSTAR_LIMITE}

Quando toco em Cartão virtual na home de cartões
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}    70
    Swipe para encontrar elemento    50   70    50    20    1000    ${CARTAO_BTN_MAIS_OPCOES}
    Clicar no botao    ${CARTAO_GERAR_CARTAO_VIRTUAL}
    Clicar no botao    ${SELEC_CARTAO_VIRTUAL}
    Inserir a senha cartão virtual

    
Quando digito a senha eletronica incorreta
    Inserir senha    ${cartao.senha_incorreta}

Quando preencho as informações do cartao adicional
    Verificar se elemento está visível    ${CARTAO_INPUT_NOME_COMPLETO}
    Input Text    ${CARTAO_INPUT_NOME_COMPLETO}    ${cartao.nome_completo}
    Input Text    ${CARTAO_INPUT_DATA_NASCIMENTO}    ${cartao.data_nascimento}
    Input Text    ${CARTAO_INPUT_CPF}    ${cartao.cpf}
    Input Text    ${CARTAO_INPUT_NUMERO_CELULAR}    ${cartao.numero_celular}
    Input Text    ${CARTAO_INPUT_EMAIL}    ${cartao.email}
    Swipe para baixo

Quando informo o cvv correto para desbloquear o cartao
    Clicar no botao    ${CARTAO_COMEÇAR_DESBLOQUEIO}
    Clicar no botao    ${CARTAO_OK_ENTENDI_DESBLOQUEIO}
    Input Text    ${CARTAO_INPUT_CVV}    ${cartao.cvv_ct043}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR}
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI}

Quando visualizo na tela informações sobre a necessidade de depositar 20 reais
    Verificar se elemento está visível    ${CARTAO_TXT_VALOR_MINIMO}    

Quando clico no botão "Senha do Cartão"
    Clicar no botao    ${CARTAO_SENHA_CARTAO}

Quando clico em desbloquear cartao tocando no switch
    ${status_contato}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    timeout=60s
    IF    '${status_contato}' == '${true}'
        Clicar no botao   ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
        Seguir para o token
        Inserir token SMS    4
        Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
        Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
        Inserir senha     ${cartao.senha}

    ELSE
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
        Seguir para o token
        Inserir token SMS    4
        Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
        Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
        Inserir senha     ${cartao.senha}
        Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}     70s
        Verificar se elemento está visível    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
        Clicar no botao   ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
    END

Quando clico em desbloquear cartao tocando no switch com token ativo
    ${status_contato}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    timeout=60s
    IF    '${status_contato}' == '${true}'
        Clicar no botao   ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}

    ELSE
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
        Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}     70s
        Verificar se elemento está visível    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
        Clicar no botao   ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
    END

Quando clico em desbloquear cartao pelo menu mais opcoes
    [Arguments]    ${cvv}
    ${status_contato}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    timeout=60s
    IF    '${status_contato}' == '${true}'
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
        Seguir para o token
        Inserir token somente CVV    ${cvv}
        Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
        Clicar no botao    ${BTN_CONTINUAR_VALIDACAO_CVV}
        Clicar no botao    ${LOGIN_BTN_INFORMAR_SENHA}
        Inserir senha      ${cartao.senha_cartao}
        Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
        Sleep    5
        Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
        Inserir senha      ${cartao.senha}
        
    ELSE
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
        Seguir para o token
        Inserir token somente CVV    ${cvv}
        Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
        Clicar no botao    ${BTN_CONTINUAR_VALIDACAO_CVV}
        Clicar no botao    ${LOGIN_BTN_INFORMAR_SENHA}
        Inserir senha      ${cartao.senha}
        Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
        Sleep    5
        Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
        Inserir senha      ${cartao.senha}
        Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    100s
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha      ${cartao.senha}
    END

Quando clico em desbloquear cartao pelo menu mais opcoes com token ativo
    ${status_contato}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    timeout=60s
    IF    '${status_contato}' == '${true}'
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}

    ELSE
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
        Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    100s
        Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
        Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
        Clicar no botao    ${CARTAO_ROUBO_PERDA}
        Clicar no botao    ${CARTAO_BLOQUEIO_SWITCH}
        Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
        Inserir senha     ${cartao.senha}
    END

Quando acesso a home de cartões
    Acessar menu cartoes

Quando toco no botão "Copiar numero do cartão" na parte inferior da tela
    E cliquei em cartao virtual
    Inserir senha    ${cartao.senha}
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_COPIAR_NUM_CARTAO}    40s
    Clicar no botao    ${CARTAO_BTN_COPIAR_NUM_CARTAO}

###E
E selecionar o cartão adicional 
    Clicar no botao    ${CARTAO_SELECIONAR_CARTAO_ADICIONAL}
E escolho meu cartão
    Clicar no botao    ${CARTAO_PULAR}
    Clicar no botao    ${CARTAO_BTN_QUERO_ESTE_CARTAO}

E cliquei em gerar cartao virtual
    Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
    Clicar no botao    ${CARTAO_GERAR_CARTAO_VIRTUAL}

E informo o cvv correto
    Verificar se elemento está visível    ${CARTAO_INPUT_CVV}
    Input Text    ${CARTAO_INPUT_CVV}    ${cartao.cvv_ct001}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR}

E informo o cvv correto sem ter ativado o token
    Verificar se elemento está visível    ${CARTAO_INPUT_CVV}
    Input Text    ${CARTAO_INPUT_CVV}    ${cartao.cvv_ct024}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR}

E clico no Banner de CashBack
    Swipe para baixo
    Clicar no botao    ${CARTAO_BTN_MEU_CASHBACK}
    ${status}=    Run Keyword And Return status    Wait Until Element Is Visible    ${CARTAO_BTN_PULAR}    20
    Log    ${status}
    Run Keyword If    ${status}    Clicar no botao    ${CARTAO_BTN_PULAR}

E informo o cvv incorreto
    Verificar se elemento está visível    ${CARTAO_INPUT_CVV}
    Input Text    ${CARTAO_INPUT_CVV}    ${cartao.cvv_incorreto_ct004}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR}

E cliquei em mais opcoes
    Swipe para encontrar elemento    50   70    50    20    500     ${CARTAO_BTN_MAIS_OPCOES}

E acessar a tela "Cotação Dólar"
    Clicar no botao    ${CARTAO_BTN_COTACAO_DOLAR}
    Clicar no botao    ${CARTAO_BTN_CONFIRMAR} 

E acessar a tela "Solicitar aumento de limite"
    Clicar no botao    ${CARTAO_BTN_SOLICITAR_AUMENTO_LIMITE}

E selecionar tipo de renda
    Clicar no botao    ${CARTAO_BTN_OPCAO_ASSALARIADO}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR_RENDA}

E cliquei em Perda ou Roubo
    Verificar se elemento está visível    ${CARTAO_BTN_PERDA_ROUBO}
    Clicar no botao                       ${CARTAO_BTN_PERDA_ROUBO}

E selecionei o cartao perdido ou roubado
    Clicar no botao                         ${CARTAO_ROUBO_PERDA}

E acionei a opção Roubaram Furtaram
    Verificar se elemento está visível    ${CARTAO_ACIONAMENTO_ROUBO_FURTO}
    Clicar no botao                       ${CARTAO_ACIONAMENTO_ROUBO_FURTO}
    Clicar no botao                       ${CARTAO_BTN_CONTINUAR_BLOQUEIO}

E cliquei em cartao adicional
    Swipe para encontrar elemento    50   70    50    20    500     ${CARTAO_BTN_CARTAO_ADICIONAL}

E clico em "Meu cashback"
    Swipe para encontrar elemento    50   70    50    20    500    ${CARTAO_BTN_MEU_CASHBACK}
    ${status}=    Run Keyword And Return status    Wait Until Element Is Visible    ${CARTAO_BTN_PULAR}    20    
    Log    ${status}
    Run Keyword If    ${status}    Clicar no botao    ${CARTAO_BTN_PULAR}

E clico para abrir o regulamento
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_CASHBACK_REGULAMENTOS}    60s
    Clicar no botao    ${CARTAO_BTN_CASHBACK_REGULAMENTOS}
    Clicar no botao    ${CARTAO_BTN_ABRIR_REGULAMENTOS} 
   
E cliquei em solicitar cartao adicional
    Clicar no botao    ${CARTAO_BTN_SOLIC_CARTAO_ADICIONAL}

E preenchi as informações do cartao adicional
    Verificar se elemento está visível    ${CARTAO_INPUT_NOME_COMPLETO}
    Input Text    ${CARTAO_INPUT_NOME_COMPLETO}    ${cartao.nome_completo}
    Input Text    ${CARTAO_INPUT_DATA_NASCIMENTO}    ${cartao.data_nascimento}
    Input Text    ${CARTAO_INPUT_CPF}    ${cartao.cpf}
    Input Text    ${CARTAO_INPUT_NUMERO_CELULAR}    ${cartao.numero_celular}
    Input Text    ${CARTAO_INPUT_EMAIL}    ${cartao.email}
    Swipe para encontrar elemento            50    90    50      10     100      ${BTN_CONTINUAR_DEFINIR_LIMITE}
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI_CART_ADC}

E cliquei em cartao virtual
    Clicar no botao    ${CARTAO_VIRTUAL}
    
E cliquei em compras por aproximação cartão fisico
    Clicar no botao    ${COMPRAS_APROXIMACAO_CARTAO_FISICO}
    Clicar no botao    ${COMPRAS_APROXIMACAO_OK_ENTENDI}

E selecionei o cartao para ativar o contactless
    Clicar no botao    ${CARTAO_SELEC_ATIVAR_CONTACTLESS}


E clico no botão confirmar após inserir a renda
    Clicar no botao    ${CARTAO_INPUT_VALOR_RENDA}
    Press Keycode    15
    Press Keycode    0
    Press Keycode    0
    Press Keycode    0
    Clicar no botao    ${CARTAO_BTN_CONFIRMAR_RENDA}

E clico em enviar renda
    Clicar no botao    ${CARTAO_BTN_ENVIAR_RENDA}

E clico no botão "Começar"
    Clicar no botao    ${CARTAO_COMEÇAR_DESBLOQUEIO}
    Clicar no botao    ${CARTAO_OK_ENTENDI_DESBLOQUEIO}
    
E clico em "Alterar vencimento"
    Clicar no botao    ${CARTAO_BTN_ALTERAR_VENCIMENTO} 

E seleciono o cartão desejado
    Clicar no botao    ${CARTAO_SELECIONAR_CARTAO_ALTERAR_VENC}
    
E cliquei em ajustar limite
    Clicar no botao    ${CARTAO_BTN_AJUSTAR_LIMITE}
    
E ajusto o limite para um valor qualquer
    Clicar no botao                       ${SELECIONAR_CARTAO_AJUSTAR_LIMITE}
    Sleep    5s
    Verificar se elemento está visível    ${CARTAO_INPUT_VALOR_ALTERAR_LIMITE}
    Clicar no botao                       ${CARTAO_INPUT_VALOR_ALTERAR_LIMITE}
    Press Keycode    67
    Clicar no botao                       ${BTN_AJUSTAR_MEU_LIMITE}

E vejo a mensagem informando o dia da ultima alteração
    Verificar se o texto está visível        ${mensagem.ja_mudou_a_data_vencimento}

E cliquei em Meu CashBack
    Swipe para baixo
    Clicar no botao    ${CARTAO_BTN_MEU_CASHBACK}

E cliquei em debito automatico
    Clicar no botao    ${CARTAO_BTN_DEBITO_AUTOMATICO}

E o limite deve ser atualizado
    ${status}=    Get Element Attribute    ${CARTAO_BTN_AJUSTAR_LIMITE}    enabled
    Run Keyword If    '${status}' == 'true'     Fail 

E cliquei no botao cadastrar novo debito selecionando o cartao
    ${status_contato}=    Run Keyword And Return Status    Wait Until Page Contains    ${mensagem.voce_nao_possui_debitos_automaticos}    timeout=40s
    IF    '${status_contato}' == '${true}'
        Clicar no botao   ${CARTAO_BTN_CAD_NOVO_DEBITO_AUT}
        Clicar no botao   ${CARTAO_CAD_DEBITO_AUTOMATICO}
        Clicar no botao   ${CARTAO_BTN_CONTINUAR_BLOQUEIO}
        Inserir senha     ${cartao.senha}
        Então vejo a mensagem    ${mensagem.debito_aut_cadastrado_sucesso}

    ELSE
        Clicar no botao    ${CONTA_DEB_AUT_CADASTRADA}
        Clicar no botao   ${CARTAO_BTN_EXCLUIR_DEB_AUT}
        Clicar no botao   ${CARTAO_BTN_CONTINUAR_BLOQUEIO}
        Inserir senha    ${cartao.senha}
        Verificar se o texto está visível    ${mensagem.debito_aut_excluido_sucesso}
        Clicar no botao    ${BTN_FECHAR}
        Wait Until Page Contains    ${mensagem.voce_nao_possui_debitos_automaticos}    timeout=40s
        Clicar no botao   ${CARTAO_BTN_CAD_NOVO_DEBITO_AUT}
        Clicar no botao   ${CARTAO_CAD_DEBITO_AUTOMATICO}
        Clicar no botao   ${CARTAO_BTN_CONTINUAR_BLOQUEIO}
        Inserir senha     ${cartao.senha}
        Então vejo a mensagem    ${mensagem.debito_aut_cadastrado_sucesso}
    END

E cliquei em ja recebi meu cartao
    Repeat Keyword    2 times    Clicar no botao    ${CARTAO_JA_RECEBI_MEU_CARTAO}

E clico em "Perda ou roubo"
    Clicar no botao    ${CARTAO_BTN_PERDA_ROUBO}

E sigo o fluxo de Perda ou roubo "Roubaram/Furtaram"
    E clico em "Perda ou roubo"
    E seleciono o cartão desejado
    Clicar no botao    ${CARTAO_BTN_ROUBARAM_FURTARAM}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR_BLOQUEIO}
    Clicar no botao    ${CARTAO_CONFIRMAR_BLOQUEIO}

E sigo o fluxo de “Compras por aproximação”
    Clicar no botao    ${COMPRAS_APROXIMACAO_CARTAO_FISICO}
    Run Keyword And Continue On Failure    Clicar no botao    ${COMPRAS_APROXIMACAO_OK_ENTENDI}
    Clicar no botao    ${CARTAO_SELEC_ATIVAR_CONTACTLESS}
    Clicar no botao    ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}

E digito a senha eletrônica INCORRETA
    Wait Until Page Contains           Digite sua senha
    Input Text Into Current Element    666666
    Clicar no botao                    ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}

Então excluo debito automatico
    ${status_contato}=    Run Keyword And Return Status    Wait Until Page Contains Element    ${CONTA_DEB_AUT_CADASTRADA}    60s
    IF    '${status_contato}' == '${true}'
        excluir debito automatico
    ELSE
        Wait Until Page Contains    ${mensagem.voce_nao_possui_debitos_automaticos}
        Clicar no botao   ${CARTAO_BTN_CAD_NOVO_DEBITO_AUT}
        Clicar no botao   ${CARTAO_CAD_DEBITO_AUTOMATICO}
        Clicar no botao   ${CARTAO_BTN_CONTINUAR_BLOQUEIO}
        Inserir senha     ${cartao.senha}
        Então vejo a mensagem    ${mensagem.debito_aut_cadastrado_sucesso}
        Clicar no botao    ${BTN_FECHAR}
        Clicar no botao                          ${HOME_BTN_CARTAO}
        Validação home cartões
        Quando Clicar no botão mais opções
        E clico em debito automatico
        excluir debito automatico
    END
E "Clico" no Confirmar Alteração
    Clicar no botao    ${CARTAO_DIA_12}
    Clicar no botao    ${CARTAO_ALTERAR_VENCIMENTO}
    Clicar no botao    ${CARTAO_CONFIRMAR_ALTERACAO}

E sigo o fluxo inserindo a senha eletrônica INCORRETA
    [Arguments]                    ${cvv}
    Clicar no botao                ${CARTAO_BTN_VAMOS_COMECAR}
    Clicar no botao                ${CARTAO_BTN_OK_ENTENDI_CVV}
    Input Text Into Current Element    ${cvv}
    Clicar no botao                    ${CARTAO_BTN_CONTINUAR}
    Clicar no botao                    ${CARTAO_BTN_OK_ENTENDI}
    Verificar se o texto está visível    ${cartao.mensagem.criar_senha_cartao}
    Input Text Into Current Element      ${cartao.senha_eletronica_incorreta}
    Clicar no botao    ${BTN_CONTINUAR_CRIAR_SENHA_CARTAO}
    Verificar se o texto está visível    ${cartao.mensagem.redigitar_senha_cartao}
    Input Text Into Current Element      ${cartao.senha_eletronica_incorreta}
    Clicar no botao    ${BTN_CONTINUAR_CRIAR_SENHA_CARTAO}
    Verificar se o texto está visível           ${cartao.mensagem.modal_digite_a_senha}
    Input Text Into Current Element    ${cartao.senha_incorreta}

###ENTAO
Então será solicitado para eu colocar minha senha eletrônica
    Verificar se o texto está visível    Digite a senha

Então ao clicar em uma data diferente sou redirecionado para outra tela
    Clicar no botao    ${CARTAO_DIA_12}
    Clicar no botao    ${CARTAO_ALTERAR_VENCIMENTO}
    Verificar se o texto está visível    Confirmar alteração

Então são é apresentada a tela com o cartão
    Verificar se elemento está visível    ${CARTAO_MODEL_CARTAO_VIRTUAL}

Então ajusto o limite máximo do cartão adicional selecionado
    Verificar se elemento está visível    ${CARTAO_INPUT_VALOR_LIMITE}
    ${valor_limite}=    Get Element Attribute     ${CARTAO_INPUT_VALOR_LIMITE}    text
    IF    '${valor_limite}==R$ 500,00'
        Input Text    ${CARTAO_INPUT_VALOR_LIMITE}      80000
    ELSE
        Input Text    ${CARTAO_INPUT_VALOR_LIMITE}      50000
    END

 Então realizo o desbloqueio do cartão
       ${valor_limite}=    Get Element Attribute     ${CARTAO_INPUT_VALOR_LIMITE}    text
    IF    '${valor_limite}==R$ 500,00'
        Input Text    ${CARTAO_INPUT_VALOR_LIMITE}      80000
    ELSE
        Input Text    ${CARTAO_INPUT_VALOR_LIMITE}      50000
    END

Então visualizo a tela de pagamento
    Sleep    10
    Verificar se elemento está visível    ${CARTAO_BTN_CONFIRMAR_ESCOLHA} 

Entao vejo a tela de sucesso e o botao de compartilhar
        Verificar se elemento está visível    ${CARTAO_COMPARTILHAR_COMPROVANTE}
        Clicar no botao          ${CARTAO_COMPARTILHAR_COMPROVANTE}


Entao visualizo a tela do Meu CashBack no Empty State
    Clicar no botao    ${CARTAO_BTN_PULAR}
    Verificar se elemento está visível    ${TELA_CASHBACK}
    Então vejo a mensagem    ${mensagem.cashback_emptystate}

Então vejo os dias 10, 29, 30 e 31 desabilitados
    Verificar se elemento não é clicável    ${CARTAO_DIA_10}
    Verificar se elemento não é clicável    ${CARTAO_DIA_29}
    Verificar se elemento não é clicável    ${CARTAO_DIA_30}
    Verificar se elemento não é clicável    ${CARTAO_DIA_31}

Então é apresentado o PDF do cashback
    Verificar se elemento está visível    ${CARTAO_TXT_PDF_CASHBACK}

Então á apresentado a tela para alterar o vencimento
    Verificar se o texto está visível    Alterar vencimento

Então será apresentada a tela de senha
    Verificar se o texto está visível    Digite a senha

Então serei direcionado a tela de informar o valor da renda
    Verificar se o texto está visível    Valor da renda mensal

Então consigo visualizar o botão "Fazer depósito"
    Swipe para encontrar elemento    50   70    50    20    500    ${HOME_BTN_FAZER_DEPOSITO}    

Então visualizo a mensagem "senha inválida, tente novamente"
    Verificar se o texto está visível    ${mensagem.senha_invalida}

Então selecionei o cartão que foi perdido ou roubado
    Verificar se elemento está visível      ${CARTAO_ROUBO_PERDA}
    Clicar no botao                         ${CARTAO_ROUBO_PERDA}

Então toco no botão para ir a próxima tela
    E acionei a opção Roubaram Furtaram

Então serei direcionado a tela de troca de senha
    Então vejo a mensagem    ${mensagem.alterar_senha_cartao}
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI}
    Então vejo a mensagem    ${mensagem.criar_senha_4_digitos}

Então visualizo a cotacao após selecionar o dia
    Clicar até encontrar o elemento com quantidade     ${CARTAO_BTN_PREVIOUS_CALENDAR}     ${CARTAO_CALENDAR_DEZ_2022}    32
    Clicar no botao    ${CARTAO_SELECIONAR_DIA_CALENDAR}  
    Verificar se elemento está visível    ${CARTAO_TXT_VALOR_COTACAO}
    Get Text    ${CARTAO_TXT_VALOR_COTACAO}

Então serei direcionado a tela de explicação da troca de senha
    Verificar se elemento está visível    ${TELA_ALTERE_SENHA_CARTAO}

Então sou levado para a tela de informação do Programa MasterCard Surpreenda
    Verificar se elemento está visível    ${CARTAO_LOGO_MASTERCARD}

Então a tela do Meu CashBack com os lançamentos
    Verificar se o texto está visível    Basta pagar suas compras com cartão Bmg na função crédito e garantir dinheiro de volta direto na sua conta!

Então verei a home com as informações do meu novo cartão e seu status (bloqueado/em preparação)
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}      70  
    Verificar se o texto está visível    Cartão em preparação

Então o botão de "Solicitar função de crédito" estará visível   
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}      70  
    Verificar se o texto está visível    Solicitar função de crédito

Então vejo o "Calendário de Cotação Dólar"
    Verificar se elemento está visível    ${CARTAO_CALENDARIO_DOLAR}

Então serei direcionado a tela de informar tipo de renda (assalariado, aposentado/pensionista ou autônomo)
    Verificar se o texto está visível    Aposentado/Pensionista
    Verificar se o texto está visível    Assalariado
    Verificar se o texto está visível    Autônomo/MEI

Então será apresentada a tela de CVV
    Verificar se o texto está visível    Código de segurança

Então receberei a mensagem de CVV incorreto e as tentativas restantes
    Então vejo a mensagem    ${mensagem.cvv_incorreto}
    Get Text    ${CARTAO_QNT_ERROS}
    Clicar no botao    ${CARTAO_BTN_OK}
    Press Keycode    67
    Press Keycode    67
    Press Keycode    67
    Input Text    ${CARTAO_INPUT_CVV}    ${cartao.cvv_correto_ct004}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR}
    Então vejo a mensagem    ${mensagem.alterar_senha_cartao}
    
Entao clico em Perda ou Roubo
    Verificar se elemento está visível    ${CARTAO_BTN_PERDA_ROUBO}
    Clicar no botao                       ${CARTAO_BTN_PERDA_ROUBO}

Então é exibido uma lista de itens de menus
    Validar exibicao da lista de mais opções

Então verifico as informações antes e bloquear o cartão
    Então vejo a mensagem                 ${mensagem.bloqueio_roubo_furto}
    Verificar se elemento está visível    ${CARTAO_CONFIRMAR_BLOQUEIO}
    Verificar se elemento está visível    ${CARTAO_NAO_BLOQUEAR}
    
Então é exibida uma tela para digitação da senha
    Verificar se elemento está visível    ${CARTAO_SENHA_SEIS_DIGITOS}

Então é exibida a opção "Ajustar limite"
    Verificar se o texto está visível   Ajustar limite

Então o aplicativo exibe uma tela com a informação de que o cliente ainda não solicitou um adicional
    Então vejo a mensagem    ${mensagem.voce_nao_solicitou_cartao_adicional}
    
Então vejo as informações do cartao virtual criado
    Então é exibida uma tela para digitação da senha
    Inserir senha   ${cartao.senha}
    Verificar se elemento está visível com tempo de espera    ${NUMERO_CARTAO_VIRUTAL}    30s
    Get Text    ${NUMERO_CARTAO_VIRUTAL}
    Verificar se elemento está visível    ${CVV_CARTAO_VIRTUAL}
    Get Text    ${CVV_CARTAO_VIRTUAL}
    Verificar se elemento está visível    ${VALIDADE_CARTAO_VIRTUAL}
    Get Text    ${VALIDADE_CARTAO_VIRTUAL}
    Verificar se elemento está visível    ${NOME_CARTAO_VIRTUAL}
    Get Text    ${NOME_CARTAO_VIRTUAL}

Então sou levado a tela de selecionar cartão
    Então vejo as informações do cartao virtual criado


Então eu ativo o cartão fisico para compras por aproximação
    Verificar se elemento está visível    ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Clicar no botao                       ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Press Keycode    8
    Press Keycode    12
    Press Keycode    16
    Press Keycode    10
    Press Keycode    12
    Press Keycode    14
    Verificar se elemento está visível    ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Clicar no botao                       ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Verificar se elemento está visível    ${TXT_CONFIRM_DESAT_COMPRAS_CONTACTLESS}
    Verificar se elemento está visível    ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Clicar no botao                       ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Press Keycode    8
    Press Keycode    12
    Press Keycode    16
    Press Keycode    10
    Press Keycode    12
    Press Keycode    14
    Verificar se elemento está visível    ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Clicar no botao                       ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Verificar se elemento está visível    ${TXT_CONFIRM_ATIV_COMPRAS_CONTACTLESS}

Então vejo a mensagem informando o dia para a proxima alteração
    Verificar se o texto está visível    ${mensagem.tera_de_aguardar}

Então receberei um pop-up com a mensagem de senha inválida
    Então vejo a mensagem    ${mensagem.senha_invalida}

Então serei solicitado a ativar o token
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI}
    Então vejo a mensagem    ${mensagem.criar_senha_4_digitos}
    Press Keycode    16
    Press Keycode    10
    Press Keycode    12
    Press Keycode    14
    Verificar se elemento está visível    ${BTN_CONTINUAR_CRIAR_SENHA_CARTAO}
    Clicar no botao    ${BTN_CONTINUAR_CRIAR_SENHA_CARTAO}
    Então vejo a mensagem    ${mensagem.criar_senha_4_digitos}
    Press Keycode    16
    Press Keycode    10
    Press Keycode    12
    Press Keycode    14
    Clicar no botao    ${BTN_CONTINUAR_CRIAR_SENHA_CARTAO}
    Inserir senha    ${cartao.senha}
    Então vejo a mensagem    ${mensagem.ativacao_token_seguranca}

Então é exibida a tela do Meu CashBack
    Verificar se elemento está visível    ${CARTAO_MODAL_MEU_CASHBACK}

Então o Continuar para Definição de limite ficará ativo e visualizo a proxima tela
    Swipe para encontrar elemento            50    90    50      10     100      ${BTN_CONTINUAR_DEFINIR_LIMITE}
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI_CART_ADC}
    Então vejo a mensagem    ${mensagem.escolha_limite_cartao_adicional}

Então é exibido o popup dizendo "A configuração de compras online (cartão fisico)foi ativada com sucesso"
    Verificar se elemento está visível    ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Clicar no botao                       ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Press Keycode    8
    Press Keycode    12
    Press Keycode    16
    Press Keycode    10
    Press Keycode    12
    Press Keycode    14
    Verificar se elemento está visível    ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Clicar no botao                       ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Verificar se elemento está visível    ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Clicar no botao                       ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}
    Press Keycode    8
    Press Keycode    12
    Press Keycode    16
    Press Keycode    10
    Press Keycode    12
    Press Keycode    14
    Verificar se elemento está visível    ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Clicar no botao                       ${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}
    Verificar se elemento está visível    ${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}

Então é exibido o popup dizendo "A configuração de compras online (cartão fisico)foi desativada com sucesso"
    Então é exibido o popup dizendo "A configuração de compras online (cartão fisico)foi ativada com sucesso"

Então consigo ativar o debito automatico
    E cliquei no botao cadastrar novo debito selecionando o cartao

Entao sigo para proxima etapa de desbloqueio cartao adicional
    Então vejo a mensagem    ${mensagem.criar_senha_4_digitos}

Então sou direcionado para a home de cartões com o cartão Desbloqueado
    Verificar se elemento está visível com tempo de espera    ${CARTAO_MODAL_BMG_MULTI}     70s
    Page Should Not Contain Element    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}

Então sou direcionado para a home de cartões com o cartão Desbloqueado para débito
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}      100

Então verifico que o botão "Perdi" está habilitado
    Verificar se elemento está visível    ${CARTAO_BTN_PERDI}
    Element Should Be Enabled             ${CARTAO_BTN_PERDI}

Então sou encaminhado a digitar a senha eletrônica
    Page Should Contain Element    ${TOKEN_DIGITAR_SENHA_CARTAO}

Então é exibida modal "senha inválida, tente novamente"
    Verificar se elemento está visível    ${CARTAO_MODAL_SENHA_INCORRETA}

Então vejo o cartão com o Status Em preparação
    Verificar se elemento está visível    ${CARTAO_MODAL_CARTAO_PREPARACAO}

Então vejo o cartão com o Status Coletado
    Verificar se elemento está visível    ${CARTAO_MODAL_CARTAO_COLETADO}

Então vejo o cartão com o Status Entregue
    Verificar se elemento está visível    ${CARTAO_MODAL_CARTAO_ENTREGUE}

Então sou direcionado a home de cartões com a mensagem "Cartão bloqueado temporariamente" e o botão "Desbloquear o cartão"
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}    70s
    Page Should Contain Text    ${cartao.mensagem.cartao_bloqueado_temporariamente}

Então o numero do cartão virtual na tela é copiado para o Clipboard do celular
    Então vejo a mensagem    ${mensagem.numero_cartao_copiado}
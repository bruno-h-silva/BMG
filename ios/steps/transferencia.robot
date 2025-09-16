*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que eu acesse a opção "Transferir dinheiro"
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    Acessar Transferências da tela Home

Dado que tenho uma transferencia realizada para "${fator}" o 3º fator
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    Acessar Transferências da tela Home
    IF    '${fator}' == 'ativar'
        Quando realizo um agendamento de transferência com valor para "${fator}" o 3º fator
        Validar 3º fator com sucesso
    ELSE IF    '${fator}' == 'nao ativar'
        Quando realizo um agendamento de transferência com valor para "${fator}" o 3º fator
        Digitar a senha   @{caracteres_senha} 
    END
    ${fechar}=    BTN_BY_NAME    fechar
    Clicar no botao    ${fechar}

    

Dado que tenha agendamento de transferencia que "${limite_diario}" o limite diario - com cartao
    [Arguments]    ${cpf}    ${senha}    ${cvv}
    Logar no app validando Token CVV    ${cpf}    ${senha}    ${cvv}
    Acessar Transferências da tela Home
    IF    '${limite_diario}' == 'ultrapasse'
        Agendar valor transferencia  ${transferencia.valor_3fator}
    ELSE
        ${valor}=    Numerify    text=$,##
        Agendar valor transferencia   ${valor}
    END
    Run Keyword And Ignore Error    Digitar a senha   @{caracteres_senha}
    ${fechar}=    BTN_BY_NAME    fechar
    Clicar no botao    ${fechar}


Dado que eu acesse a opção "Transferir dinheiro" com cartao
    [Arguments]    ${cpf}    ${senha}    ${cvv}
    Logar no app validando Token CVV    ${cpf}    ${senha}    ${cvv}
    Acessar Transferências da tela Home

###QUANDO


###E


###ENTAO
Então o agendamento da transferência é realizado com sucesso
    Verificar se elemento está visível com tempo de espera    ${TRANSFERIR_TITULO_AGENDAMENTO_SUCESSO}    ${TIMEOUT}

Então transferência é realizada com sucesso
    Verificar se elemento está visível    ${TRANSFERIR_TXT_SUCESSO}
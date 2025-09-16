*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que acessei a funcionalidade do Divide conta após validar Token
    [Arguments]     ${cpf}      ${senha}    
    Dado que cliente acessa o menu lateral com token ativo           ${cpf}      ${senha}
    Quando o cliente clica em "Dividir conta" da home

###QUANDO
Quando visualizo a mensagem
    [Arguments]                            ${mensagem}
    Validar mensagem                       ${mensagem}

###E 
E o botão "Dividir nova conta" está habilitado
    Verificar se elemento está visível        ${DIVIDE_CONTA_BTN_NOVA_CONTA}

###ENTAO
Entao visualizo esta mesma mensagem ao acessar a tela de contas pagas
    [Arguments]                            ${mensagem}
    Clicar no botao                        ${DIVIDE_CONTA_BTN_PAGOS}  
    Validar mensagem                       ${mensagem}

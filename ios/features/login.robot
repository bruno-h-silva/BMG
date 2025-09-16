*** Settings ***
Resource    ../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App 

*** Variables ***
# massa cenários positivos
${mensagem}         ${login.mensagem}

*** Test Cases ***
CT01 - Validar login com sucesso sem utilizar o token
    [Tags]     CT-001    SZERO-744       daniel.arruda
    Dado que estou na tela de login do Meu BMG  
    Quando insiro meus dados corretamente                       ${login.cpf}      ${login.senha}
    Então devo visualizar a mensagem                            ${mensagem.logar_com_sucesso}

# => Cenario esta bloqueado por o elemento da mensagem nao esta aparecendo
# no XML dos elementos das paginas
# CT02 - Validar login com CPF incorreto
#     [Tags]     CT-002    SZERO-746    uilen.moreira
#     Dado que estou na tela de Login do Meu BMG
#     Quando informo um cpf inválido                              ${login.cpf_invalido}  
#     Então devo visualizar a mensagem                            ${mensagem.cpf_invalido}

CT03 - Validar login com token ativo (SMS)
    [Tags]     CT-003    SZERO-747    daniel.arruda
    Dado que estou na tela de login do Meu BMG 
    Quando finalizo a ativação do meu token SMS                 ${login.cpf_token_sms}      ${login.senha} 
    Então devo visualizar a mensagem                            ${mensagem.token_com_sucesso_sms}

CT04 - Validar login com token ativo (CVV)
    [Tags]     CT-004    SZERO-748    eduardo_azevedo
    Dado que estou na tela de login do Meu BMG 
    Quando finalizo a ativação do meu token CVV                 ${login.cpf_token_cvv}      ${login.senha}     ${login.token_cvv}
    Então devo visualizar a mensagem                            ${mensagem.token_com_sucesso_cvv}

CT05 - Validar tentativa de login com senha incorreta
    [Tags]     CT-005    SZERO-745       uilen.moreira
    Dado que estou na tela de login do Meu BMG  
    Quando informo minha senha incorretamente                   ${login.cpf}      ${login.senha_invalida}
    Então devo visualizar a mensagem                            ${mensagem.senha_incorreta}

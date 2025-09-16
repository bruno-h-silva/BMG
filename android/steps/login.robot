*** Settings ***
Resource    ../resources/base.robot

*** Keywords *** 
 
#### QUANDO
Quando informo um cpf inválido
    [Arguments]                                 ${cpf_invalido}
    Wait Until Element Is Visible               ${HOME_BTN_ENTRAR}           
    Click Element                               ${HOME_BTN_ENTRAR}
    Inserir cpf                                 ${cpf_invalido}       
     
Quando informo minha senha incorretamente
    [Arguments]      ${cpf}      ${senha} 
    Wait Until Element Is Visible               ${HOME_BTN_ENTRAR}            ${TIMEOUT} 
    Click Element                               ${HOME_BTN_ENTRAR} 
    Inserir cpf                                 ${cpf}
    Inserir senha                               ${senha}

Quando finalizo a ativação do meu token SMS
    [Arguments]     ${cpf}      ${senha} 
    Fazer login            ${cpf}      ${senha}  
    Seguir para o token
    Inserir token SMS      4             
    
Quando finalizo a ativação do meu token CVV
    [Arguments]     ${cpf}      ${senha}       ${token}
    Fazer login                                 ${cpf}      ${senha}
    Seguir para o token
    Inserir token CVV                           ${token}

Quando realiza a ativação do token CVV
    [Arguments]     ${token}
    Input Text    ${TOKEN_DIGITAR_SENHA_CARTAO}    159357
    Press Keycode     66
    Seguir para o token
    Sleep    3s
    Inserir token CVV   ${token}

#### ENTÃO                  
Então deverá ser exibida uma mensagem de cpf inválido
    [Arguments]     ${mensagem}
    Validar mensagem                            ${mensagem}
  

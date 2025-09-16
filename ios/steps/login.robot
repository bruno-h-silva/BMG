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
    Fazer login                                 ${cpf}      ${senha}  
    Seguir para o token
    Inserir token SMS                          
    
Quando finalizo a ativação do meu token CVV
    [Arguments]     ${cpf}      ${senha}       ${token}
    Fazer login                                 ${cpf}      ${senha}
    Seguir para o token cvv
    Inserir token CVV                           ${token}

  

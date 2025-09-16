*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${auxilio}        ${duda.auxilio}
${mensagem}       ${duda.auxilio.mensagem}


*** Test Cases ***

CT01 - Auxilios - Auxilio emergencial - Validar FAQ
    [Tags]     CT-001   SZERO-897    leonardo.mesquita   duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf1}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Emergencial
    Então devo visualizar a mensagem    ${auxilio.mensagem.faq}

CT02 - Auxilios - Auxilio emergencial - Site da caixa
    [Tags]     CT-002   SZERO-896   leonardo.mesquita   duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf2}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Emergencial
    E seleciona a opção site da Caixa
    Então sou redirecionado para a url    ${auxilio.mensagem.url}           

CT03 - Auxilios - Auxilio emergencial - Auxilio Brasil
    [Tags]     CT-003   SZERO-895   leonardo.mesquita   duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf3}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Emergencial
    E seleciona a opção “Auxilio Brasil”
    Então devo visualizar a mensagem   ${auxilio.mensagem.faq2}           

CT04 - Auxilios - Auxilio emergencial - Saiba mais
    [Tags]     CT-004   SZERO-894   leonardo.mesquita   duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf4}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Emergencial
    E seleciona a opção "Saiba mais"
    Então sou redirecionado para a url    ${auxilio.mensagem.url2}      

CT05 - Auxilios - Auxilio Brasil - Auxilio Emergencial
    [Tags]     CT-005   SZERO-898   leonardo.mesquita  duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf5}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Brasil    
    E seleciona a opção “Auxilio Emergencial”
    Então devo visualizar a mensagem    ${auxilio.mensagem.faq}

CT06 - Auxilios - Auxilio Brasil - Site da caixa
    [Tags]     CT-006   SZERO-899   leonardo.mesquita   duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf6}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Brasil
    E selecionar a opção site da Caixa Auxilio Brasil   
    Então sou redirecionado para a url    ${auxilio.mensagem.url}     

CT07 - Auxilios - Auxilio emergencial - Auxilio Brasil
    [Tags]     CT-007   SZERO-900   leonardo.mesquita   duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf7}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Brasil    
    Então devo visualizar a mensagem    ${auxilio.mensagem.faq2}

CT08 - Auxilios - Auxilio Brasil - Validar texto hint Auxilio Brasil
    [Tags]     CT-008   SZERO-1630   thiago.campos  duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf8}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Brasil
    E clico no hint ao lado da FAQ
    Então devo visualizar a mensagem    ${auxilio.mensagem.faq3}

CT09 - Validar texto hint Auxilio Emergencial
    [Tags]     CT-009   SZERO-1631   leonardo.mesquita   duda_logada
    Dado que realizei uma pesquisa na duda    ${auxilio.cpf8}    ${auxilio.senha}    ${auxilio.pesquisa_auxilio_duda}
    Quando o cliente seleciona Auxilio Emergencial
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ                     ${auxilio.mensagem.faq_hint}

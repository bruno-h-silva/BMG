*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${dicas_seguranca}          ${duda.dicas_seguranca}
${mensagem}                 ${duda.dicas_seguranca.mensagem}
 

*** Test Cases ***
CT01 - Validar faq dicas de segurança
    [Tags]     CT-001    SZERO-1388    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${dicas_seguranca.cpf}    ${dicas_seguranca.senha}    ${dicas_seguranca.pesquisar} 
    Então visualizo a faq com dicas de segurança                ${mensagem.mensagem_faq}
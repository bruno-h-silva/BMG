*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${aposentadoria}                     ${duda.aposentadoria}
${mensagem}                          ${duda.aposentadoria.mensagem}

*** Test Cases ***

CT001 - Validar Saber mais sobre portabilidade
    [Tags]     CT-001    SZERO-1230    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${aposentadoria.cpf}      ${aposentadoria.senha}    ${aposentadoria.pesquisar}
    Quando clico em saber mais sobre portabilidade
    Então a Duda me redireciona para a URL		              ${aposentadoria.url}

CT002 - Validar FAQ Aposentadoria e Previdência
    [Tags]     CT-002    SZERO-1229    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${aposentadoria.cpf}      ${aposentadoria.senha}    ${aposentadoria.pesquisar}
    Então visualizo um FAQ	                              ${mensagem.faq}

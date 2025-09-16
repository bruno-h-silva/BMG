*** Settings ***
Resource    ../../resources/base.robot
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${prefixado}        ${duda.prefixado}

*** Test Cases ***
CT001 - Validar FAQ títulos prefixados
    [Tags]     CT-001    SZERO-783    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${prefixado.cpf}    ${prefixado.senha}    ${prefixado.pesquisar}
    Então devo visualizar a mensagem    ${prefixado.mensagem}

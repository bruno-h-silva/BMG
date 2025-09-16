*** Settings ***
Resource    ../../resources/base.robot
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${prefixado}        ${duda.prefixado}

*** Test Cases ***
CT001 - Validar FAQ títulos prefixados
    [Tags]     CT-001    SZERO-763    thiago.campos
    Dado que realizei uma pesquisa na duda    ${prefixado.cpf_ct01}    ${prefixado.senha}    ${prefixado.pesquisar}
    Então devo visualizar a mensagem    ${prefixado.mensagem}
    E visualizo as opções "Voltar ao menu principal" e "Finalizar"
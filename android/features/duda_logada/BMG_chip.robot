*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${bmg_chip}                     ${duda.bmg_chip}
${mensagem}                     ${duda.bmg_chip.mensagem}

*** Test Cases ***
CT01 - Validar faq BMG chip
    [Tags]     CT-001    SZERO-1686    thiago.campos
    Dado que realizei uma pesquisa na duda      ${bmg_chip.cpf}    ${bmg_chip.senha}    ${bmg_chip.pesquisar}
    Então visualizo a mensagem    ${mensagem.faq_chip}

CT02 - Validar saber mais sobre bmg chip
    [Tags]     CT-002    SZERO-1688    thiago.campos
    Dado que realizei uma pesquisa na duda      ${bmg_chip.cpf2}    ${bmg_chip.senha}    ${bmg_chip.pesquisar}
    Quando seleciono a opção "Saber mais sobre Bmg Chip"
    Então sou redirecionado para a url    ${bmg_chip.url.planos}

CT03 - Validar colocar crédito no bmg chip
    [Tags]     CT-003    SZERO-1689    thiago.campos
    Dado que realizei uma pesquisa na duda      ${bmg_chip.cpf3}    ${bmg_chip.senha}    ${bmg_chip.pesquisar}
    Quando seleciono a opção "Colocar crédito no Bmg Chip"
    Então sou redirecionado para a url    ${bmg_chip.url.recarga}
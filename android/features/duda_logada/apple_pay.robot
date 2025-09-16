*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${apple_pay}                            ${duda.apple_pay}
${mensagem}                             ${duda.apple_pay.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Apple Pay
    [Tags]     CT-001    SZERO-1106    vitor.galinari
    Dado que realizei uma pesquisa na duda          ${apple_pay.cpf_ct01}      ${apple_pay.senha}    ${apple_pay.pesquisar}
    Então visualizo um FAQ 			                ${mensagem.faq}

CT002 - Validar opção Ver sobre cartão virtual
    [Tags]    CT-002    vitor.galinari
    Dado que realizei uma pesquisa na duda          ${apple_pay.cpf_ct02}      ${apple_pay.senha}    ${apple_pay.pesquisar}     
    Quando clico no botão                           ${apple_pay.ver_sobre_cartao_virtual}
    Então visualizo um FAQ                          ${mensagem.ver_sobre_cartao_virtual}

CT003 - Validar opção Ver como pagar por aproximação
    [Tags]    CT-003    vitor.galinari
    Dado que realizei uma pesquisa na duda         ${apple_pay.cpf_ct03}    ${apple_pay.senha}    ${apple_pay.pesquisar}
    Quando clico no botão                          ${apple_pay.ver_como_pagar_por_aproximacao}
    Então visualizo um FAQ                         ${mensagem.ver_como_pagar_por_aproximacao}


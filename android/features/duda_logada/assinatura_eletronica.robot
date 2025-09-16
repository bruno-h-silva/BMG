*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${assinatura_eletronica}                     ${duda.assinatura_eletronica}
${mensagem}                                  ${duda.assinatura_eletronica.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Assinatura eletrônica
    [Tags]     CT-001    SZERO-1079    leonardo.mesquita
    Dado que realizei uma pesquisa na duda        ${assinatura_eletronica.cpf_ct01}      ${assinatura_eletronica.senha}    ${assinatura_eletronica.pesquisar}
    Então visualizo um FAQ 			              ${mensagem.faq}

CT002 - Validar Saber mais sobre segurança Assinatura eletrônica
    [Tags]     CT-002    SZERO-1096    leonardo.mesquita
    Dado que realizei uma pesquisa na duda        ${assinatura_eletronica.cpf_ct02}      ${assinatura_eletronica.senha}    ${assinatura_eletronica.pesquisar}
    Quando clico no botão                         ${assinatura_eletronica.saber_mais_seguranca}
    Então sou redirecionado para a url            ${assinatura_eletronica.url}


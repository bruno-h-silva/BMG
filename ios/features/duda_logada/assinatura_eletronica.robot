*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${assinatura_eletronica}                     ${duda.assinatura_eletronica}
${mensagem}                                  ${duda.assinatura_eletronica.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Assinatura eletrônica
    [Tags]     CT-001    SZERO-1236    bruno.hsilva
    Dado que realizei uma pesquisa na duda        ${assinatura_eletronica.cpf}      ${assinatura_eletronica.senha}    ${assinatura_eletronica.pesquisar}
    Então visualizo um FAQ 			              ${mensagem.faq}

CT002 - Validar Saber mais sobre segurança Assinatura eletrônica
    [Tags]     CT-002    SZERO-1235    bruno.hsilva
    Dado que realizei uma pesquisa na duda        ${assinatura_eletronica.cpf}      ${assinatura_eletronica.senha}    ${assinatura_eletronica.pesquisar}
    Quando clico em saber mais sobre seguranca
    Então a Duda me redireciona para a URL            ${assinatura_eletronica.url}


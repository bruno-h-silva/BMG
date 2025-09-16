*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${CDI}                               ${duda.CDI}
${mensagem}                            ${duda.CDI.mensagem}

*** Test Cases ***
CT001 - Validar FAQ CDI
    [Tags]     CT-001    SZERO-1034    renan.bortoletto
    Dado que realizei uma pesquisa na duda             ${CDI.cpf}      ${CDI.senha}    ${CDI.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq}

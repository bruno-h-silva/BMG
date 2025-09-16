*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${cesta_servicos}				${duda.cesta_servicos}
${mensagem}				        ${duda.cesta_servicos.mensagem}	

*** Test Cases ***
CT001 - Validar faq cesta de serviços
    [Tags]     CT-001   SZERO-1398   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${cesta_servicos.cpf}     ${cesta_servicos.senha}    ${cesta_servicos.pesquisar_cesta_serviços}  
    Então visualizo um FAQ	                                         ${mensagem.faq}

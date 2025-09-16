*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${compra_nao_reconhecida}                             ${duda.compra_nao_reconhecida}
${mensagem}                                           ${duda.compra_nao_reconhecida.mensagem}

*** Test Cases ***
# CT001 - Validar faq compra não reconhecida
#     [Tags]     CT-001    SZERO-1404    bruno.hsilva
#     Dado que realizei uma pesquisa na duda                ${compra_nao_reconhecida.cpf}      ${compra_nao_reconhecida.senha}    ${compra_nao_reconhecida.pesquisar}
#     Quando clico em compra nao reconhecida
#     Então visualizo um FAQ	                              ${mensagem.faq}	

# CT002 - Validar texto hint compra não reconhecida
#     [Tags]     CT-002    SZERO-1405    bruno.hsilva
#     Dado que realizei uma pesquisa na duda                ${compra_nao_reconhecida.cpf}      ${compra_nao_reconhecida.senha}    ${compra_nao_reconhecida.pesquisar}
#     Quando clico em compra nao reconhecida
#     E clico no hint ao lado da FAQ
#     Então visualizo um FAQ	                              ${mensagem.faq_hint}	

# CT003 - Validar falar com atendente em compra não reconhecida
#     [Tags]     CT-003    SZERO-1406    bruno.hsilva
#     Dado que realizei uma pesquisa na duda                ${compra_nao_reconhecida.cpf}      ${compra_nao_reconhecida.senha}    ${compra_nao_reconhecida.pesquisar}
#     Quando clico em compra nao reconhecida
#     E clico em "Falar com atendente"
#     Então sou redirecionado a Transbordo Humano da Duda Logada    ${compra_nao_reconhecida.transbordo}
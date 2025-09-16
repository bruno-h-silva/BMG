*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${falar_com_sac}				            ${duda.falar_com_sac}
${mensagem}				                    ${duda.falar_com_sac.mensagem}

*** Test Cases ***

CT001 -Validar faq falar com o SAC
    [Tags]     CT-001   SZERO-1119   bruno.hsilva
    Dado que realizei uma pesquisa na duda		${falar_com_sac.cpf}     ${falar_com_sac.senha}    ${falar_com_sac.pesquisar}  
    Então visualizo um FAQ 			            ${mensagem.faq}

CT002 -Validar falar com atendente em falar com o SAC
    [Tags]     CT-002   SZERO-1383   bruno.hsilva
    Dado que realizei uma pesquisa na duda		${falar_com_sac.cpf}     ${falar_com_sac.senha}    ${falar_com_sac.pesquisar}
    Quando clico em falar com atendente
    Então a Duda me direciona para o atendimento humano pelo WhatsApp
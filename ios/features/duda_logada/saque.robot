*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${saque}                    ${duda.saque}
${mensagem}                 ${duda.saque.mensagem}


*** Test Cases ***

CT001 - Validar redirecionamento saque pelo app
    [Tags]     CT-001   SZERO-1351   vinicius.alves
    Dado que realizei uma pesquisa na duda                                                               ${saque.cpf}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 		                                         ${saque.saque_app}


CT002 - Validar faq saque em caixa eletrônico
    [Tags]     CT-002   SZERO-1352   vinicius.alves
    Dado que realizei uma pesquisa na duda                       ${saque.cpf}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico em "Saque em Caixa Eletrônico"
    Então visualizo um FAQ	 									 ${mensagem.faq}	

CT003 - Validar buscar caixa eletrônico
    [Tags]     CT-003   SZERO-1353   vinicius.alves
    Dado que realizei uma pesquisa na duda                       ${saque.cpf}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico em "Saque em Caixa Eletrônico"
    E clico em "Buscar caixa eletrônico"
    Então sou redirecionado para a tela                   		 ${saque.tela_buscar_caixa_eletronico}

CT004 - Validar faq saque no cartão de crédito com cartão
    [Tags]     CT-004   SZERO-1354   vinicius.alves
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_cartao}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico em "Saque no Cartão de Crédito"
    Então visualizo um FAQ	 									 ${mensagem.faq_cartao}

CT005 - Validar solicitar saque pelo app
    [Tags]     CT-005   SZERO-1355   vinicius.alves
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_cartao}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico em "Saque no Cartão de Crédito"                                 	
    E clico em "Solicitar saque pelo app"
    Então sou redirecionado para a tela                          ${saque.tela_saque_cartao_credito}

CT006 - Validar faq saque no cartão de crédito sem cartão
    [Tags]     CT-006   SZERO-1356   vinicius.alves
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_sem_cartao}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico em "Saque no Cartão de Crédito"
    Então visualizo a mensagem                                   ${mensagem.faq_sem_cartao}

    
CT007 - Validar encontrar banco 24 horas
    [Tags]     CT-007   SZERO-1239   vinicius.alves
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_cartao}     ${saque.senha}    ${saque.pesquisa}
    Quando clico em "Saque no Cartão de Crédito"                        
    E clico em "Encontrar Banco 24Horas"
    Então sou redirecionado para a tela                   		 ${saque.tela_buscar_caixa_eletronico}

CT008 - Validar redirecionamento pix saque e troco
    [Tags]     CT-008   SZERO-1242   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${saque.cpfct08}     ${saque.senha}    ${saque.pesquisa}
    Quando clico em "Pix Saque Pix Troco"
    Então sou redirecionado para a funcionalidade de Pix saque e troco no app
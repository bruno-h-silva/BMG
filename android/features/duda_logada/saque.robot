*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${saque}                    ${duda.saque}
${mensagem}                 ${duda.saque.mensagem}


*** Test Cases ***

CT001 - Validar redirecionamento saque pelo app
    [Tags]     CT-001   SZERO-978   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                                                               ${saque.cpf_ct01}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 		                                         ${saque.saque_app}
    Então sou redirecionado para a funcionalidade de Saque pelo App no app                   		     ${saque.tela_saque}

CT002 - Validar faq saque em caixa eletrônico
    [Tags]     CT-002   SZERO-979   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_ct02}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 		 ${saque.saque_caixa_eletronico}
    Então visualizo um FAQ	 									 ${mensagem.faq}	

CT003 - Validar buscar caixa eletrônico
    [Tags]     CT-003   SZERO-980   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_ct03}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 		 ${saque.saque_caixa_eletronico}
    E clico em "Buscar caixa eletrônico"
    Então sou redirecionado para a tela                   		 ${saque.tela_buscar_caixa_eletronico}

CT004 - Validar faq saque no cartão de crédito com cartão
    [Tags]     CT-004   SZERO-981   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_ct04}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 		 ${saque.saque_cartao_credito}
    Então visualizo um FAQ	 									 ${mensagem.faq_cartao}

CT005 - Validar solicitar saque pelo app
    [Tags]     CT-005   SZERO-984   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_ct05}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 	     ${saque.saque_cartao_credito}
    E clico em "Solicitar saque pelo app"
    Então sou redirecionado para a tela                          ${saque.tela_saque_cartao_credito}

CT006 - Validar faq saque no cartão de crédito sem cartão
    [Tags]     CT-006   SZERO-985   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_ct06}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 	     ${saque.saque_cartao_credito}
    Então visualizo a mensagem                                   ${mensagem.faq_sem_cartao}

CT007 - Validar faq saque no cartão de crédito sem cartão
    [Tags]     CT-007   SZERO-983   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_ct07}     ${saque.senha}    ${saque.pesquisa}  
    Quando clico no botão                                 	     ${saque.pix_saque_pix_troco}
    Então sou redirecionado para a tela                          ${saque.tela_pix_saque_troco}
    
CT008 - Validar encontrar banco 24 horas
    [Tags]     CT-008   SZERO-982   bruna.aribeiro
    Dado que realizei uma pesquisa na duda                       ${saque.cpf_ct08}     ${saque.senha}    ${saque.pesquisa}
    Quando clico no botão                                 		 ${saque.saque_cartao_credito}
    E clico em "Encontrar Banco 24Horas"
    Então sou redirecionado para a tela                   		 ${saque.tela_buscar_caixa_eletronico}


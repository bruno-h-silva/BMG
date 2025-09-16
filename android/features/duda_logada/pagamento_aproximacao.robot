*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${pagamento_aproximacao}	    ${duda.pagamento_aproximacao}
${mensagem}				        ${duda.pagamento_aproximacao.mensagem}	

*** Test Cases ***
CT001 - Validar FAQ Pagamento por aproximação Cliente com cartão
    [Tags]     CT-001   SZERO-1108   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${pagamento_aproximacao.cpf}     ${pagamento_aproximacao.senha}    ${pagamento_aproximacao.pesquisa}  
    Então visualizo um FAQ	                                     ${mensagem.faq}

CT002 - Validar Cliente com cartão - Quero configurar
    [Tags]     CT-002   SZERO-1109   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${pagamento_aproximacao.cpf2}     ${pagamento_aproximacao.senha}    ${pagamento_aproximacao.pesquisa}  
    Quando clico no botão                                        ${pagamento_aproximacao.quero_configurar}
    Então sou redirecionado para a tela Compras por aproximação

CT003 - Validar FAQ - Cliente SEM cartão
    [Tags]     CT-003   SZERO-1110   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${pagamento_aproximacao.sem_cartao}     ${pagamento_aproximacao.senha}    ${pagamento_aproximacao.pesquisa}  
    Então visualizo um FAQ                                       ${mensagem.faq_sem_cartao}

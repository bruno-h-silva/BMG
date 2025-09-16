*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${mastercard_surpreenda}                    ${duda.mastercard_surpreenda}
${mensagem}                 	            ${duda.mastercard_surpreenda.mensagem}

*** Test Cases ***
CT001 - Validar faq mastercard surpreenda com cartão
    [Tags]     CT-001   SZERO-1065   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf_ct01}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}
    Então visualizo a FAQ mastercard surpreenda

CT002 - Validar como funciona mastercard surpreenda
    [Tags]     CT-002   SZERO-1069   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf_ct02}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}
    Então sou redirecionado para a tela como funciona mastercard  			      ${mastercard_surpreenda.url}

CT003 - Validar quero particpar mastercard surpreenda
    [Tags]     CT-003   SZERO-1067   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf_ct03}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}
    Então sou redirecionado para a url mastercard  		           ${mastercard_surpreenda.url_cadastro}

CT004 - Validar saber mais sobre o cartão em mastercard surpreenda
    [Tags]     CT-004   SZERO-1068   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	               ${mastercard_surpreenda.cpf_sem_cartao_ct04}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}
    Então sou redirecionado para a tela cartoes  		           ${mastercard_surpreenda.tela_cartões}

CT005 - Validar conhecer parceiros mastercard surpreenda
    [Tags]     CT-005   SZERO-1070   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf_ct05}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}
    Então sou redirecionado para a url conhecer parceiro  		           ${mastercard_surpreenda.url_parceiros}

CT006 -Validar faq mastercard surpreenda sem cartão
    [Tags]     CT-006   SZERO-1066   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf_sem_cartao_ct06}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}
    Então visualizo um FAQ sem cartao

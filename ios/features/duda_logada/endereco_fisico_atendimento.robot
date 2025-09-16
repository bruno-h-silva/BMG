*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${endereco_fisico_atendimento}				${duda.endereco_fisico_atendimento}
${mensagem}				                    ${duda.endereco_fisico_atendimento.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Endereço físico/ atendimento
    [Tags]     CT-001   SZERO-1241   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${endereco_fisico_atendimento.cpf}     ${endereco_fisico_atendimento.senha}    ${endereco_fisico_atendimento.pesquisar}  	    
    Então visualizo um FAQ 	  		   	           ${mensagem.faq}

CT002 - Validar Buscar por agência ou loja Endereço físico/ atendimento
    [Tags]     CT-002   SZERO-1240   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${endereco_fisico_atendimento.cpf}     ${endereco_fisico_atendimento.senha}    ${endereco_fisico_atendimento.pesquisar}  
    Quando clico em buscar por agencia ou loja 
    Então sou redirecionado para a url  		   ${endereco_fisico_atendimento.url}

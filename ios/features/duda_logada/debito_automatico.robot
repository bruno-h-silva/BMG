*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${debito_automatico}              ${duda.debito_automatico}
${mensagem}                       ${duda.debito_automatico.mensagem}

*** Test Cases ***
CT01 - Validar selecionar empresa de Energia elétrica e gás para débito automático
    [Tags]     CT-001   SZERO-835    bruno.hsilva
    Dado que realizei uma pesquisa na duda              ${debito_automatico.cpf}      ${debito_automatico.senha}                 ${debito_automatico.pesquisar}
    QUANDO clico em "Energia elétrica e gás" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT02 - Validar selecionar empresa de Outros para débito automático
    [Tags]     CT-002   SZERO-839    bruno.hsilva
    Dado que realizei uma pesquisa na duda             ${debito_automatico.cpf}      ${debito_automatico.senha}                  ${debito_automatico.pesquisar}
    QUANDO clico em "Outros" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT03 - Validar selecionar empresa de Saneamento para débito automático
    [Tags]     CT-003   SZERO-841    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    Quando clico em "Saneamento" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT04 - Validar selecionar empresa de Telecomunicações para débito automático
    [Tags]     CT-004   SZERO-843    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Telecomunicações" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT05 - Validar selecionar empresa de Prefeituras para débito automático
    [Tags]     CT-005   SZERO-846    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Prefeituras" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT06 - Validar selecionar empresa de Órgãos governamentais para débito automático
    [Tags]     CT-006   SZERO-837    bruno.hsilva
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    QUANDO clico em "Órgãos governamentais" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"
 
CT07 - Validar débito automático possuo cartão que pode ser cadastrado
    [Tags]     CT-007   SZERO-832    bruno.hsilva
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf_com_cartao_credito}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    QUANDO clico em "Cartão de crédito" de debito automatico 
	Então visualizo a mensagem "Selecione o cartão que deseja colocar em débito automático:"     ${mensagem.mensagem_add_cartão_credito}

CT08 - Validar Prefeituras para débito automático
    [Tags]     CT-008   SZERO-845    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Prefeituras" de debito automatico 
	Então visualizo os botões com a lista             ${CIDADES}

CT09- Validar cancelar débito automático
    [Tags]     CT-009   SZERO-830    bruno.hsilva
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    QUANDO clico em "Cancelar" de debito automatico
    Então visualizo a mensagem da Duda "Cadastro em andamento do débito automático foi cancelado com sucesso"                    ${mensagem.mensagem_cadastro_cancelado}

CT10- Validar débito automático sem possuir cartão que pode ser cadastrado
    [Tags]     CT-010   SZERO-831   bruno.hsilva
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    QUANDO clico em "Cartão de crédito" de debito automatico 
    Então visualizo a mensagem da Duda "Você não possui cartões que possa cadastrar em débito automático"                        ${mensagem.mensagem_voce_nao_possui_cartoes}

CT11 - Validar empresas de Saneamento para débito automático
    [Tags]     CT-011   SZERO-840    bruno.hsilva    
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    Quando clico em "Saneamento" de debito automatico 
    Então visualizo os botões com a lista             ${EMPRESAS_SANEAMENTO}

CT12 - Validar selecionar empresa de Telecomunicações para débito automático
    [Tags]     CT-012   SZERO-842    bruno.hsilva    
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    Quando clico em "Telecomunicações" de debito automatico 
    Então visualizo os botões com a lista             ${EMPRESAS_TELECOM}

CT013 - Validar empresas de Energia elétrica e gás para débito automático
    [Tags]     CT-013   SZERO-834    bruno.hsilva    
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Energia elétrica e gás" de debito automatico 
    Então visualizo os botões com a lista             ${EMPRESAS_ENERGIA_E_GAS}

CT014 - Validar empresas de Órgãos governamentais para débito automático
    [Tags]     CT-014   SZERO-836    bruno.hsilva    
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Órgãos governamentais" de debito automatico 
    Então visualizo os botões com a lista             ${ORGAOS_GOVERNAMENTAIS}

CT15 - Validar empresas de Outros para débito automático
    [Tags]     CT-015   SZERO-838    bruno.hsilva    
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}        ${debito_automatico.pesquisar}
    Quando clico em "Outros" de debito automatico 
    Então visualizo os botões com a lista             ${OUTROS}

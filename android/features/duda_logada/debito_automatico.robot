*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${debito_automatico}              ${duda.debito_automatico}
${mensagem}                       ${duda.debito_automatico.mensagem}

*** Test Cases ***
CT01 - Validar selecionar empresa de Energia elétrica e gás para débito automático
    [Tags]     CT-001   SZERO-654    bruno.hsilva
    Dado que realizei uma pesquisa na duda              ${debito_automatico.cpf}      ${debito_automatico.senha}                 ${debito_automatico.pesquisar}
    QUANDO clico em "Energia elétrica e gás" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT02 - Validar selecionar empresa de Outros para débito automático
    [Tags]     CT-002   SZERO-660    bruno.hsilva
    Dado que realizei uma pesquisa na duda             ${debito_automatico.cpf2}      ${debito_automatico.senha}                  ${debito_automatico.pesquisar}
    QUANDO clico em "Outros" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT03 - Validar selecionar empresa de Saneamento para débito automático
    [Tags]     CT-003   SZERO-662    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    Quando clico em "Saneamento" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT04 - Validar selecionar empresa de Telecomunicações para débito automático
    [Tags]     CT-004   SZERO-663    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf4}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Telecomunicações" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT05 - Validar selecionar empresa de Prefeituras para débito automático
    [Tags]     CT-005   SZERO-665    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf5}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Prefeituras" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"

CT06 - Validar selecionar empresa de Órgãos governamentais para débito automático
    [Tags]     CT-006   SZERO-658    bruno.hsilva
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf6}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    QUANDO clico em "Órgãos governamentais" de debito automatico 
    E clico em qualquer empresa
    Então visualizo a mensagem da Duda "Qual é o código do débito automático"
 
CT07 - Validar débito automático possuo cartão que pode ser cadastrado
    [Tags]     CT-007   SZERO-648    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf_com_cartao_credito}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    QUANDO clico em "Cartão de crédito" de debito automatico 
	Então visualizo a mensagem "Selecione o cartão que deseja colocar em débito automático:"     ${mensagem.mensagem_add_cartão_credito}

CT08 - Validar Prefeituras para débito automático
    [Tags]     CT-008   SZERO-844    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf8}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    QUANDO clico em "Prefeituras" de debito automatico 
	Então visualizo os botões com a lista             ${CIDADES}

CT09- Validar cancelar débito automático
    [Tags]     CT-009   SZERO-643    bruna.aribeiro
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf9}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    Quando clico em "Cancelar"
    Então visualizo a mensagem da Duda "Cadastro em andamento do débito automático foi cancelado com sucesso"                    ${mensagem.mensagem_cadastro_cancelado}
    E visualizo o menu inicial da Duda Logada

CT10- Validar débito automático sem possuir cartão que pode ser cadastrado
    [Tags]     CT-010   SZERO-645   bruna.aribeiro
    Dado que realizei uma pesquisa na duda           ${debito_automatico.cpf10}      ${debito_automatico.senha}                    ${debito_automatico.pesquisar}
    Quando clico em "Cartão de Crédito"
    Então visualizo a mensagem da Duda "Você não possui cartões que possa cadastrar em débito automático"                        ${mensagem.mensagem_voce_nao_possui_cartoes}
    E visualizo o menu final da Duda Logada

CT11 - Validar empresas de Saneamento para débito automático
    [Tags]     CT-011   SZERO-667    vinicius.franca
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf11}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    Quando clico em "Saneamento" de debito automatico 
    Então visualizo os botões com a lista             ${EMPRESAS_SANEAMENTO}

CT12 - Validar selecionar empresa de Telecomunicações para débito automático
    [Tags]     CT-012   SZERO-669    vinicius.franca
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf12}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    Quando clico em "Telecomunicações" de debito automatico 
    Então visualizo os botões com a lista             ${EMPRESAS_TELECOM}

CT013 - Validar empresas de Energia elétrica e gás para débito automático
    [Tags]     CT-013   SZERO-652    leonardo.mesquita
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf13}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    E clico em "Energia elétrica e gás"
    Então visualizo os botões com a lista             ${EMPRESAS_ENERGIA_E_GAS}

CT014 - Validar empresas de Órgãos governamentais para débito automático
    [Tags]     CT-014   SZERO-656    leonardo.mesquita
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf14}      ${debito_automatico.senha}                   ${debito_automatico.pesquisar}
    E clico em "Órgãos governamentais"
    Então visualizo os botões com a lista             ${ORGAOS_GOVERNAMENTAIS}

CT15 - Validar empresas de Outros para débito automático
    [Tags]     CT-015   SZERO-670    vinicius.franca
    Dado que realizei uma pesquisa na duda            ${debito_automatico.cpf15}      ${debito_automatico.senha}        ${debito_automatico.pesquisar}
    Quando clico em "Outros" de debito automatico 
    Então visualizo os botões com a lista             ${OUTROS}
*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${poupa_pra_mim}              ${duda.poupa_pra_mim}

*** Test Cases ***
CT01 - Validar FAQ sem PPM
    [Tags]     CT-001    SZERO-784    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Então visualizo a FAQ: "vi aqui e você não está poupando com o Poupa pra Mim."
    E visualizo as opções "Mais informações" e "Sair"

CT02 - Validar FAQ Mais informações sem PPM
    [Tags]     CT-002    SZERO-785    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Mais informações"
    Então visualizo a FAQ: "Quer um jeito mais fácil para guardar dinheiro?
    E visualizo as opções "Ativar Poupa pra Mim", "Saber mais" e "Sair"

CT03 - Validar Ativar PPM Mais informações sem PPM
    [Tags]     CT-003    SZERO-786    daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Mais informações"
    E clico em "Ativar Poupa pra Mim”
    E passo pelo o walktrough do Poupa pra mim
    Então sou direcionado para a tela de Termos de adesão para aderir ao Poupa pra Mim dentro do App

CT04 - Validar FAQ com PPM
    [Tags]     CT-004    SZERO-788    daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Então visualizo a FAQ: "Tem certeza de que quer cancelar o Poupa pra Mim?
    E visualizo as opções "Mais informações", "Pausar Poupa pra mim", "Resgatar benefício", "Cancelar Poupa pra mim" e "Sair"

CT05 - Validar Cancelar Poupa pra mim Mais informações com PPM
    [Tags]     CT-005    SZERO-794    daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Mais informações"
    E clico na opção "Cancelar Poupa pra mim"
    E valido token na duda
    Então sou direcionado para a tela de Cancelamento dentro do App

CT06 - Validar Pausar Poupa pra mim com PPM
    [Tags]     CT-006    SZERO-795    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Pausar Poupa pra mim"
    Então sou direcionado para a tela de Arredondar transações dentro do app

CT07 - Validar Cancelar Poupa pra mim com PPM
    [Tags]     CT-007    SZERO-762    daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Cancelar Poupa pra mim"
    E valido token na duda
    Então sou direcionado para a tela de Cancelamento dentro do App

CT08 - Validar Saber mais MAis informações sem PPM
    #CENÁRIO NÃO FUNCIONAL
    [Tags]     CT-008    SZERO-787    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Mais informações"
    E clico em "Saber mais"
    Então sou redirecionado para o YouTube, em um vídeo de "Como ativar o Poupa Pra Mim no meu_BMG" 

CT09 - Validar FAQ Mais informações com PPM
    [Tags]     CT-009    SZERO-790    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Mais informações"
    Então visualizo a FAQ: "Toda vez que você faz uma transação, arredondamos para o próximo valor cheio

CT10 - Validar Pausar PPM Mais informações com PPM
    [Tags]     CT-010    SZERO-791    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Mais informações"
    E clico na opção "Pausar Poupa pra mim"
    Então sou direcionado pra a tela de Ajustes do PPM dentro do App

CT11 - Validar Resgatar benefícios Mais informações com PPM
    [Tags]     CT-011    SZERO-793    daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Mais informações"
    E clico na opção "Resgatar benefícios"
    Então sou direcionado pra a tela de Resgatar dinheiro dentro do App

CT12 - Validar Resgatar benefício com PPM
    [Tags]     CT-012    SZERO-796    daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar}
    Quando clico na opção "Resgatar benefício"
    Então sou direcionado pra a tela de Resgatar dinheiro dentro do App
    
CT13 - Validar faq poupa pra mim
    [Tags]     CT-013    SZERO-1320    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${poupa_pra_mim.cpf_poupa_pra_mim1}      ${poupa_pra_mim.senha}     ${poupa_pra_mim.pesquisar_poupa}
    Então visualizo um FAQ                                  ${poupa_pra_mim.faq}
*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${mensagem}         ${onboarding.mensagem}
${url}              ${onboarding.url}
${dicas}            ${onboarding.dicas}

*** Test Cases ***    
CT01 - Validar identificação de cliente sem conta 
    [Tags]     CT-001    SZERO-423    bruno.hsilva   
    Dado que clico em abra sua conta
    Quando insiro um cpf que não possui conta a ser verificado            
    Então sou redirecionado para tela de Informe seu email                ${mensagem.informe_seu_email}
 
CT02 - Validar identificação do token por email
    [Tags]     CT-002    SZERO-425    daniel.arruda   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}
    Então sou redirecionado para a tela de Digite seu celular                            ${mensagem.digite_seu_celular} 

# Elemento do CPF nao esta mapeado na tela, impossivel interagir
# CT03 - Validar mensagem de cpf inválido
#     [Tags]     CT-003    SZERO-422    bruno.hsilva    failed
#     Dado que clico em abra sua conta
#     Quando informo um cpf                                     ${onboarding.cpf_invalido}
#     Então deverá ser exibida uma mensagem de cpf inválido
 
CT04 - Validar exibição do modal seus dados pessoais.
    [Tags]     CT-004    SZERO-433    bruno.hsilva   
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta 
    E clico em “?”
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais    ${mensagem.pq_inf_cpf_email_cel} 

CT05 - Validar fechar modal Seus dados pessoais pelo botão "X"
    [Tags]     CT-005    SZERO-446   eduardo.bazevedo   
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta
    E clico em “?”
    E clico no ícone “X”    ${mensagem.pq_inf_cpf_email_cel}
    Entao o modal de Seus dados pessoas deverá ser fechado

CT06 - Validar fechar modal Seus dados pessoais pelo botão "entendi"
    [Tags]     CT-006    SZERO-443   bruno.hsilva   
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta 
    E clico em “?”
    E clico no botão “Entendi”    ${mensagem.pq_inf_cpf_email_cel}
    Entao o modal de Seus dados pessoas deverá ser fechado

CT07 - Validar exibição do site do banco central pelo botão "Banco Central do Brasil"
    [Tags]     CT-007    SZERO-445   uilen.moreira   
    Dado que estou na tela de login do Meu BMG
    Quando clico em abrir conta 
    E clico em “?”
    E clico no botão “Banco Central do Brasil”
    Entao deverá ser exibido a página do Banco central do Brasil    ${url}
    
CT08 - Validar exibição do modal de Seus dados pessoas na tela de Digite seu Celular
    [Tags]    CT-008    SZERO-450    daniel.arruda   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório       ${onboarding.email}
    E clico em “?”
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais   ${mensagem.pq_inf_cpf_email_cel}
    
CT09 - Validar identificação de celular com celular válido
    [Tags]    CT-009    SZERO-452    uilen.moreira   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_valido}
    E insiro um token SMS                                                                ${onboarding.token_valido}
    Então devo ser redirecionado para a tela de Boas vindas da Duda
    
CT10 - Validar exibição de politica de privacidade e uso do banco bmg
    [Tags]    CT-010    SZERO-444    daniel.arruda   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}
    E clico em “?”
    Entao devo visualizar um modal informando a necessidade de informar os dados pessoais    ${mensagem.pq_inf_cpf_email_cel}

CT11 - Validar aceite de politica de privacidade e uso do banco bmg.
    [Tags]    CT-011    SZERO-442    daniel.arruda   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório     ${onboarding.email}
    E clico em politica de privacidade para aceitar os termos
    Então sou redirecionado para a tela de Digite seu celular                            ${mensagem.digite_seu_celular} 

CT12 - Validar exibição de politica de privacidade e uso do banco bmg sem aceite.(ALINE ESTA VERIFICANDO SE ESTA CORRETO FLUXO)
    [Tags]    CT-012    SZERO-440    daniel.arruda   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório     ${onboarding.email}
    E clico em politica de privacidade e nao aceito os termos
    Então botao continuar fica desabilitado

CT13 - Validar retorno a tela de digite seu celular
    [Tags]    CT-013    SZERO-438    daniel.arruda   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório     ${onboarding.email}
    E insiro um celular para validar um código de confirmação                             ${onboarding.celular_valido}
    E clico em alterar o celular
    Então sou redirecionado para a tela de Digite seu celular                             ${mensagem.digite_seu_celular}

CT14 - Validar CPF com conta aberta
    [Tags]    CT-014    SZERO-430    bruno.hsilva   
    Dado que clico em abra sua conta
    Quando informo um cpf                                     ${onboarding.cpf_cadastrado}
    Então é exibida um modal com o texto “Você já é um Cliente :)” – com os botões “Acessar minha conta” e “Voltar”    ${mensagem.cliente_bmg}

CT15 - Validar direcionamento do botão "Acessar minha conta" para usuário que já possui conta
    [tags]    CT-015    SZERO-429    bruno.hsilva   
    Dado que clico em abra sua conta
    Quando informo um cpf                                          ${onboarding.cpf_cadastrado}
    E é exibido um modal com o texto “Você já é um Cliente 🙂”    ${mensagem.cliente_bmg}
    E clico no botão “Acessar minha conta”
    Então sou direcionado para a tela de digitação de senha eletrônica

CT16 - Validar CPF Com Cadastro Iniciado e não Finalizado
    [tags]    CT-016    SZERO-427    bruno.hsilva   
    Dado que clico em abra sua conta
    Quando informo um cpf                                          ${onboarding.cpf_cadastro_iniciado}
    Então é exibida uma Tela “Identificação” – Com o Telefone Celular ou E-mail para selecionar e os botões “Reiniciar Cadastro” e “Continuar”     ${mensagem.telefone_celular}    ${mensagem.msg_email}

# ABERTO BUG - https://bancobmg.atlassian.net/browse/ALCN-2400
# CT17 - Validar CPF COM CONTA ABERTA > "Voltar" (BRENO VERIFICANDO COMPORTAMENTO DO BOTAO VOLTAR)
#     [tags]    CT-017    SZERO-428    uilen.moreira    failed
#     Dado que clico em abra sua conta
#     Quando informo um cpf                                          ${onboarding.cpf_cadastrado}
#     E é exibido um modal com o texto “Você já é um Cliente 🙂”     ${mensagem.cliente_bmg}
#     E clico no botão “Voltar”
#     Então sou redirecionado para tela de Informe seu e CPF
 
 CT18 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Como gostaria de ser chamado?
    [tags]    CT-018    SZERO-426    uilen.moreira   
    Dado que na tela de identificação e informe um CPF que já tenha iniciado o cadastro    ${onboarding.cpf_continuar_cadastro_nome}    
    Quando escolho receber token por sms
    E insiro um token SMS                                                                  ${onboarding.token_valido}
    Então o chat é exibido do mesmo ponto que parei como ser chamado

CT19 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Documento de identificação
    [tags]    CT-019    SZERO-424    uilen.moreira   
    Dado que na tela de identificação e informe um CPF que já tenha iniciado o cadastro    ${onboarding.cpf_dados_pessoais}    
    Quando escolho receber token por sms
    E insiro um token SMS                                                                  ${onboarding.token_valido}
    Então o chat é exibido do mesmo ponto que parei envio de documento

CT20 - Validar mensagem de email invalido
    [Tags]    CT-020    SZERO-435   eduardo.bazevedo   
    Dado que informe um cpf aleatório
    Quando informo um email                                   ${onboarding.email_incorreto}
    Então deverá ser exibida a mensagem de email inválido     ${mensagem.email_invalido}

CT21 - Validar informar token SMS inválido
    [Tags]    CT-021    SZERO-448    daniel.arruda   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_valido}
    E insiro um token SMS                                                                ${onboarding.token_invalido}
    Então deverá ser exibido um modal informando que o “Token inserido incorreto! “

CT22 - Validar fechar modal de serviço indisponível para celular inválido
    [Tags]    CT-022    SZERO-437   uilen.moreira   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_invalido}
    E clico em “Ok, entendi”
    Então sou redirecionado para a tela de Digite seu celular                            ${mensagem.digite_seu_celular}

CT23 - Boas Vindas: COMO DESEJA SER CHAMADO
    [Tags]    CT-023    SZERO-434   uilen.moreira   
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    Então visualizo a mensagem “Fala pra mim, como você gostaria que eu te chamasse?    ${mensagem.fala_p_mim_como_te_chamar}
    E o campo de texto aberto para digitação (“Escreva aqui sua mensagem”)              ${mensagem.escreva_aqui_sua_msg}

CT24 - Validar identificação de celular com celular inválido
    [Tags]    CT-024    SZERO-451   thiago.campos   
    Dado que estou na tela Digite seu Celular
    Quando insiro um celular inválido para validar um código de confirmação
    Então devo visualizar um modal informando que não é possível prosseguir

CT25 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Estado em que foi emitido o documento
    [Tags]    CT-025    SZERO-419   uilen.moreira   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct25}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo de “Estado em que foi emitido o documento”

CT26 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Endereço
    [Tags]    CT-026    SZERO-387   uilen.moreira   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct26}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo de “Endereço”

CT27 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Qual a sua renda
    [Tags]    CT-027    SZERO-389   thiago.campos   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct27}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo de “Qual a sua renda”

CT28 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Pessoa Politicamente Exposta
    [Tags]    CT-028    SZERO-396   thiago.campos   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct28}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo de “Pessoa Politicamente Exposta”

CT29 - Validar modal de dicas de como tirar uma boa foto dos documentos
    [Tags]    CT-029    SZERO-431   vinicius.franca   
    Dado que clico no botão no botão “Ok, estou pronto“     ${onboarding.nome}    ${mensagem.escreva_aqui_sua_msg} 
    Quando um modal de dicas é apresentado na tela
    Então eu valido os textos exibidos no modal             ${dicas.tire_o_documento}    ${dicas.local_iluminado}    ${dicas.nao_deixe_o_dedo_aparecer}    ${dicas.dentro_da_validade}    ${dicas.ordem_de_tirar_foto}
    E os dois botões “Começar” e o “X” (fechar)

CT30 - Validar informar um CEP único
    [Tags]    CT-030    SZERO-376   uilen.moreira   
    Dado que estou no “Chat da Duda” no fluxo de endereço, na pergunta “Para continuar, fala para mim o CEP de onde você mora….”
    Quando informo o CEP válido
    E informar o nome do meu “bairro” e “logradouro” (CEPs únicos não são preenchidos automaticamente o bairro e rua)
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço

CT31 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Conhecer planos
    [Tags]    CT-031    SZERO-405   thiago.campos   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct31}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo de “Conhecer planos”

CT32 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Você nasceu no Brasil?
    [Tags]    CT-032    SZERO-408   bruno.hsilva   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado       ${onboarding.cpf_ct32}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo   ${mensagem.voce_nasceu_no_brasil}

CT33 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Estado em que nasceu?
    [Tags]    CT-033    SZERO-409   bruno.hsilva   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado        ${onboarding.cpf_ct33}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo    ${mensagem.qual_estado_voce_nasceu}

CT34 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Você é natural de qual município?    
    [Tags]    CT-034    SZERO-414   bruno.hsilva   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado        ${onboarding.cpf_ct34}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo    ${mensagem.natural_qual_municipio}

CT35 - Informar um nome válido
    [Tags]    CT-035    SZERO-432   vinicius.franca   
    Dado que estou na tela de boas vindas (chat da Duda - Primeira tela do chat no onbording) 
    Quando clico no botão iniciar cadastro
    E digito um nome               ${onboarding.nome}        ${mensagem.escreva_aqui_sua_msg}
    Então visualizo a mensagem     ${mensagem.abertura_de_conta}
    E o botão “Ok, estou pronto”

CT36 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Órgão emissor documento
    [Tags]    CT-036    SZERO-415   vinicius.franca   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct36}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo    ${mensagem.orgao_emissor}

CT37 - Validar se o usuário está sendo direcionado para a etapa onde ele parou - Data de emissão documento
    [Tags]    CT-037    SZERO-418   vinicius.franca   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct37}
    Quando faço o fluxo de “Onde você estava”
    Então sou direcionado para a pergunta relacionado ao fluxo    ${mensagem.data_emissao}

CT38 - Validar Edições de endereços - CEP Único / Normal
    [Tags]    CT-038    SZERO-390   uilen.moreira   
    Dado que estou no fluxo de Endereço do Onboarding 
    Quando estiver na tela de revisão do Endereço
    Então devo conseguir editar os campos já preenchidos.

CT39 - Validar Edições do documentos
    [Tags]    CT-039    SZERO-393   uilen.moreira   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct39}
    Quando faço o fluxo de “Onde você estava”
    Então devo conseguir editar os campos já preenchidos

CT40 - Validar dados de Renda e Naturalidade
    [Tags]    CT-040    SZERO-380   uilen.moreira   
    Dado que estou no fluxo de “Dados de renda”
    Quando informo o valor mensal da renda
    Então devo informar minha Naturalidade e local de Nascimento

CT41 - Validar PPE e Dados do Documento de Identidade
    [Tags]    CT-041    SZERO-381   uilen.moreira   
    Dado que estou no fluxo de “PPE”
    Quando informo que sou uma pessoa politicamente exposta
    Então devo seguir para o fluxo de enviar dados pessoais

CT42 - Validar reiniciar cadastro
    [Tags]     CT-042    SZERO-375    uilen.moreira
    Dado que informo o cpf para reinicio de cadastro corretamente
    E insiro um celular para validar um código de confirmação        ${onboarding.celular_valido}
    E insiro um token SMS                                            ${onboarding.token_valido}
    Quando reinicio o cadastro    
    Então visualizo a mensagem                                       ${mensagem.dados_apagados}

CT43 - Validar termos de adesão
    [Tags]    CT-043    SZERO-395   uilen.moreira   
    Dado que estou no fluxo de “Termo de Adesão”
    Quando estiver na tela de Termo de Adesão
    Então devo abrir os termos de adesão e avaliar se está tudo certo

CT44 - Validar informar um CEP válido NAO único
    [Tags]    CT-044    SZERO-377   uilen.moreira   
    Dado que estou no “Chat da Duda” no fluxo de endereço, na pergunta “Para continuar, fala para mim o CEP de onde você mora….”
    Quando informo o CEP válido NAO único
    Então finalizo o fluxo sendo direcionado para a tela de conferência de endereço

CT45 - Validar explicação e escolha de cartão    
    [Tags]    CT-045    SZERO-2631   uilen.moreira   
    Dado que envio o documento com foto e selfie
    Quando escolho um dos cartões disponíveis
    Verificar se o texto está visível    ${onboarding.mensagem.mensagem_CEP}

CT46 - Alterar celular no primeiro envio de token
    [Tags]    CT-046    SZERO-2636    uilen.moreira   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório     ${onboarding.email}
    E insiro um celular para validar um código de confirmação                             ${onboarding.celular_valido}
    E clico em alterar o celular
    Então sou redirecionado para a tela de Digite seu celular                             ${mensagem.digite_seu_celular}

CT47 - Validar enviar CEP incorreto no fluxo de Endereço
    [Tags]    CT-047    SZERO-2647    uilen.moreira   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct47}
    Quando informo o CEP invalido
    Então visualizo um FAQ    ${mensagem.cep_nao_encontrado}

CT49 - Validar ler regulamento em Plano de Benefícios
    [Tags]    CT-049    SZERO-2650    uilen.moreira   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct49}
    Quando faço o fluxo de “Onde você estava”
    E clico na opção “Ler regulamento”
    Então exibe o Regulamento do Programa de Benefícios para o usuário

CT50 - Validar senha incorreta no fluxo de Criar Senha
    [Tags]    CT-050    SZERO-2649    uilen.moreira   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado    ${onboarding.cpf_ct50}
    Quando faço o fluxo de “Onde você estava”
    E clico no botão “Estou pronto”
    E clico no botão "Ok, entendi"
    E informo uma senha incorreta
    E informo uma senha incorreta novamente
    Então visualizo a FAQ    ${mensagem.senha_invalida}

CT51 - Validar Acesso ao cadastro com um novo cliente
    [Tags]    CT-051    SZERO-2635    bruno.hsilva   
    Dado que solicito o envio um código de confirmação para o email com cpf aleatório    ${onboarding.email}
    E insiro um celular para validar um código de confirmação                            ${onboarding.celular_valido}
    E insiro um token SMS                                                                ${onboarding.token_valido}
    Então devo ser redirecionado para a tela de Boas vindas da Duda

CT52 - Validar Não PPE
    [Tags]    CT-052    SZERO-2644    bruno.hsilva   
    Dado que estou realizando o pré-cadastro do onboarding e respondi não para PPE    ${onboarding.cpf_ct52}
    E clico no botao com o texto "continuar"
    Então visualizo a FAQ                       ${mensagem.carteira_habitacao}

# Esta com impedimento no card: https://bancobmg.atlassian.net/browse/TQA-20
# CT53 - Validar fluxo de criação de senha
#     [Tags]    CT-053    SZERO-374   vinicius.franca    failed
#     Dado que estou no fluxo de “Plano de benefícios”
#     Quando crio uma senha válida
#     Então sou direcionado para a tela “Terminamos, [nome]”

CT-54 - Receber código por e-mail: CPF COM CADASTRO INICIADO E NÃO FINALIZADO
    [Tags]     CT-054    AUT-16    vinicius.franca    core   
    Dado que retomei meu cadastro clicando em abrir conta com o CPF já antes utilizado, sem token    ${onboarding.cpf_ct54}
    Quando seleciono "Email" na tela de identificação
    E preencho o código recebido por email
    Então visualizo a mensagem                                                                       ${mensagem.vamos_continuar}
    E o botão "Continuar" deve estar habilitado

CT55 - Validar cadastro reprovado
    [Tags]    CT-055   AUT-3    vinicius.franca   
    Dado que clico em abra sua conta
    Quando insiro um cpf de cadastro reprovado    ${onboarding.cpf_conta_reprovada}
    Então visualizo a mensagem                    ${mensagem.cadastro_reprovado}

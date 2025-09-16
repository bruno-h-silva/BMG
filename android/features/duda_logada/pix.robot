*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${pix}              ${duda.pix}
${mensagem}         ${duda.pix.mensagem}


*** Test Cases ***
CT01 - Validar visualizacão faq pix
    [Tags]     CT-001    SZERO-84    iago.ramos
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct01}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico no hint do pix
    Então visualizo um FAQ                                               ${mensagem.faq_hint}

CT02 - Validar receber pix - Agora não
    [Tags]     CT-002    SZERO-107    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct02}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão                                                ${pix.receber_pix}                        
    E seleciono a opção "Agora não"
    Então devo visualizar a mensagem                                     ${mensagem.duda_despedida}

CT03 - Validar enviar pix - Agora não
    [Tags]     CT-003    SZERO-104    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct03}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão                                                ${pix.enviar_pix}                        
    E seleciono a opção "Agora não"
    Então devo visualizar a mensagem                                     ${mensagem.duda_despedida}

CT04 - Validar cadastrar chave pix - Agora não
    [Tags]     CT-004    SZERO-99    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct04}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão "Cadastrar chave"                      
    E seleciono a opção "Agora não"
    Então devo visualizar a mensagem                                     ${mensagem.duda_despedida}

CT05 - Validar gerenciar chave pix - Agora não
    [Tags]     CT-005    SZERO-102    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct05}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão "Gerenciar chaves Pix"                      
    E seleciono a opção "Agora não"
    Então devo visualizar a mensagem                                     ${mensagem.duda_despedida}

CT06 - Validar enviar pix
    [Tags]     CT-006    SZERO-103    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct06}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão                                                ${pix.enviar_pix}                        
    E seleciono para prosseguir com a operação
    Então devo visualizar a mensagem                                     ${mensagem.tela_pix_contatos}

CT07 - Validar receber pix
    [Tags]     CT-007    SZERO-106    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct07}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão                                                ${pix.receber_pix}                        
    E seleciono para prosseguir com a operação
    Então devo visualizar a mensagem                                     ${mensagem.tela_pix_contatos}

CT08 - Validar pagar com qrcode
    [Tags]     CT-008    SZERO-106    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct08}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico na opção "Pagar com QR Code" da lista                       
    E seleciono para prosseguir com a operação
    Então devo visualizar a mensagem                                     ${mensagem.tela_pix_contatos}

CT09 - Validar fechar hint pelo botão Entendi
    [Tags]     CT-009    SZERO-91    iago.ramos    
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct09}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no hint do pix                 
    E clico no botão "Entendi"
    Então devo visualizar a mensagem                                     ${mensagem.faq_mensagem}

CT10 - Validar ajustar limite de pix
    [Tags]     CT-010    SZERO-100    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct10}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão "Ajustar limite Pix"                  
    Então devo visualizar a mensagem                                     ${mensagem.tela_meus_limites_pix}

CT11 - Validar ver minhas chaves pix
    [Tags]     CT-011    SZERO-101    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct11}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão "Gerenciar chaves Pix"
    E seleciono para prosseguir com a operação                        
    Então devo visualizar a mensagem                                     ${mensagem.tela_minhas_chaves}

CT12 - Validar cadastrar chave pix
    [Tags]     CT-012    SZERO-90    daniel.arruda
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct12}    ${pix.senha}    ${pix.pesquisar_pix}
    Então devo visualizar a mensagem                                     ${mensagem.pergunta_opções_pix}
    Quando clico no botão "Cadastrar chave"       
    E seleciono para prosseguir com a operação
    Então devo visualizar a mensagem                                     ${mensagem.tela_cadastrar_chave_pix}

CT13 -Validar faq PIX
    [Tags]     CT-013   SZERO-1426   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       	             ${pix.cpf_ct13}     ${pix.senha}    ${pix.pesquisar_pix}  
    Então visualizo um FAQ 			                                     ${mensagem.faq_pix}

CT14 - Validar cadastrar contato PIX
    [Tags]     CT-014    SZERO-1423    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct14}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Cadastrar contato Pix"
    Então sou redirecionado para a funcionalidade de Meus Contatos PIX

CT15 - Validar redirecionamento pagar com QR Code
    [Tags]     CT-015    SZERO-1435    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct15}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico na opção "Pagar com QR Code" da lista
    E seleciono para prosseguir com a operação
    E clico no botão "Ir para Pix"
    Então sou redirecionado para a Home de PIX no app

CT16 - Validar cancelar agendamento PIX cancelar
    [Tags]     CT-016    SZERO-1533    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct16}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Cancelar agendamento Pix"
    E clico em "Cancelar agendamento" de pix
    Então deve ser direcionado para tela de extrato

CT17 - Validar faq preciso de ajuda PIX
    [Tags]     CT-017    SZERO-1534    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct17}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção "Preciso de ajuda"
    Então visualizo um FAQ                                               ${mensagem.faq_pix_ajuda}
 
CT18 - Validar atendimento por Whatsapp PIX
    [Tags]     CT-018    SZERO-1535    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct18}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção "Preciso de ajuda"
    E clico em "Falar com o BMG"
    E clico em "Atendimento por WhatsApp" da lista
    Então sou redirecionado a Transbordo Humano da Duda Logada           ${mensagem.whatsapp}   

CT19 - Validar faq falar com o BMG PIX
    [Tags]     CT-019    SZERO-1536    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct19}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção "Preciso de ajuda"
    E clico em "Falar com o BMG"
    Então visualizo um FAQ                                               ${mensagem.faq_contatos_BMG}

CT20 - Validar Pagar com QR Code Agora não PIX
    [Tags]     CT-020    SZERO-1525    leonardo.mesquiata
    Dado que realizei uma pesquisa na duda                                                   ${pix.cpf_ct20}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico na opção "Pagar com QR Code" da lista
    E seleciono a opção "Agora não"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"        ${mensagem.duda_despedida}        
    E visualizo o botão "Falar com a Duda" 

CT21 - Validar compartilhar chave PIX agora não
    [Tags]     CT-021    SZERO-1529    leonardo.mesquiata
    Dado que realizei uma pesquisa na duda                                                   ${pix.cpf_ct21}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção Compartilhar chave PIX
    E seleciono a opção "Agora não"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"        ${mensagem.duda_despedida}        
    E visualizo o botão "Falar com a Duda" 

CT22 - Validar faq cancelar agendamento PIX
    [Tags]     CT-022    SZERO-1532    leonardo.mesquiata
    Dado que realizei uma pesquisa na duda                               ${pix.cpf_ct22}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção Cancelar agendamento PIX
    Então visualizo um FAQ                                               ${mensagem.cancelamento_pix}

CT23 - Validar PIX saque e PIX troco agora não
    [Tags]     CT-023    SZERO-1531    vinicius.franca
    Dado que realizei uma pesquisa na duda                                                   ${pix.cpf_ct23}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Pix Saque e Pix Troco"
    E seleciono a opção "Agora não"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"        ${mensagem.duda_despedida}        
    E visualizo o botão "Falar com a Duda" 

CT24 - Validar copia e cola PIX agora não
    [Tags]     CT-024    SZERO-1527    vinicius.franca
    Dado que realizei uma pesquisa na duda                                                   ${pix.cpf_ct24}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Pix copia e cola"
    E seleciono a opção "Agora não"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"        ${mensagem.duda_despedida}        
    E visualizo o botão "Falar com a Duda"

CT25 - Validar copia e cola PIX
    [Tags]     CT-025    SZERO-1526    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${pix.cpf_ct25}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Pix copia e cola"
    E clico em "Copia e Cola" de pix 
    Então devo visualizar a mensagem                      ${mensagem.tela_pix_contatos}

CT26 - Validar compartilhar chave PIX
    [Tags]     CT-026    SZERO-1528    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${pix.cpf_ct26}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Compartilhar chave Pix"
    E clico em "Compartilhar chave Pix" de pix 
    Então devo visualizar a mensagem                      ${mensagem.tela_pix_contatos}

CT27 - Validar PIX saque e PIX troco
    [Tags]     CT-027    SZERO-1530    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${pix.cpf_ct27}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Pix Saque e Pix Troco"
    E clico em "Fazer Pix Saque e Troco" de pix 
    Então devo visualizar a mensagem                      ${mensagem.tela_pix_contatos}

CT28 - Validar faq reclamações PIX
    [Tags]     CT-028    SZERO-1537    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${pix.cpf_ct28}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção "Preciso de ajuda"
    E clico em "Falar com o BMG"
    E clico em "Reclamações"
    Então devo visualizar a mensagem                      ${mensagem.faq_reclamacao}

CT29 - Validar acessar site do Banco Central PIX
    [Tags]     CT-029    SZERO-1538    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${pix.cpf_ct29}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção "Preciso de ajuda"
    E clico em "Falar com o BMG"
    E clico em "Reclamações"
    E clico em "Acessar site do Banco Central"
    Então sou redirecionado para a url                    ${pix.url_banco}

CT30 - Validar voltar para o menu PIX
    [Tags]     CT-030    SZERO-1539    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${pix.cpf_ct30}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando seleciono a opção "Preciso de ajuda"
    E clico em "Menu Pix" da lista
    Então sou redirecionado para a tela                   ${pix.menu_inicial_duda}


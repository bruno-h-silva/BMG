*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${transbordo}               ${duda.transbordo}
${mensagem}                 ${duda.transbordo.mensagem}
 
*** Test Cases ***
CT01 - Validar transbordo ao clicar em Meu cartão não chegou
    [Tags]     CT-001    SZERO-620    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em cartao de credito                          
    E clico em "Meu cartão não chegou" da lista
    Então a Duda me direciona para o atendimento humano pelo WhatsApp  

CT02 - Validar transbordo ao Solicitar 2 via de fatura
    [Tags]     CT-002    SZERO-618    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct02}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em cartao de credito    
    E seleciono a opção "Solicitar 2 via de fatura"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT03 - Validar transbordo ao Aumentar limite de crédito
    [Tags]     CT-003    SZERO-619    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct03}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em cartao de credito
    E seleciono a opção "Aumentar limite de crédito"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp    

CT04 - Validar transbordo ao clicar em Outro motivo
    [Tags]     CT-004    SZERO-628     vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct04}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em cartao de credito 
    E seleciono a opção "Outro motivo"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT05 - Validar transbordo ao clicar em Consultar meu empréstimo
    [Tags]     CT-005    SZERO-632    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct05}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico no emprestimo consignado                            
    E seleciono a opção "Consultar meu empréstimo"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT06 - Validar transbordo ao clicar em Solicitar novo empréstimo
    [Tags]     CT-006    SZERO-630    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct06}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico no emprestimo consignado
    E seleciono a opção "Solicitar novo empréstimo"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT07 - Validar transbordo ao clicar em Perdi meu cartão
    [Tags]     CT-007    SZERO-621    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct07}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em cartao de credito
    E seleciono a opção "Perdi meu cartão"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT08 - Validar transbordo ao clicar em Contestar compra
    [Tags]     CT-008    SZERO-624    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct08}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em cartao de credito
    E seleciono a opção "Contestar compra"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT09 - Validar transbordo ao clicar em Valor diferente do contratado
    [Tags]     CT-009    SZERO-634    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct09}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico no emprestimo consignado
    E seleciono a opção "Valor diferente do contratado"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT10 - Validar transbordo ao clicar em Não reconheço um empréstimo
    [Tags]     CT-010   SZERO-636   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct10}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico no emprestimo consignado
    E seleciono a opção "Não reconheço um empréstimo"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT11 - Validar transbordo ao Solicitar função de crédito
    [Tags]     CT-011    SZERO-617    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct11}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em cartao de credito
    E seleciono a opção "Solicitar função de crédito"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT12 - Validar transbordo ao clicar em Cartão de crédito
    [Tags]     CT-012    SZERO-679    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct12}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Cartão de crédito"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT13 - Validar transbordo ao clicar em Mundo Bmg Loja virtual
    [Tags]     CT-013    SZERO-685    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct13}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Mundo Bmg Loja virtual"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT14 - Validar transbordo ao clicar em Renegociação
    [Tags]     CT-014   SZERO-638   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct14}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico no emprestimo consignado
    E seleciono a opção "Renegociação"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT15 - Validar transbordo ao clicar em Outro motivo no menu de Empréstimo Consignado
    [Tags]     CT-015   SZERO-640   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct15}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico no emprestimo consignado
    E seleciono a opção "Outro motivo"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT16 - Validar transbordo ao clicar em Opções de investimento do Bmg
    [Tags]     CT-016   SZERO-646   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct16}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção "Opções de investimento do Bmg"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp
    
CT17 - Validar transbordo ao clicar em Serviços básicos da conta
    [Tags]     CT-017    SZERO-673    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct17}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Serviços básicos da conta"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT18 - Validar transbordo ao clicar em Meu plano
    [Tags]     CT-018    SZERO-675    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct18}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Meu plano"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT19 - Validar transbordo ao clicar em Boleto depósito
    [Tags]     CT-019    SZERO-677    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct19}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Boleto depósito"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT20 - Validar transbordo ao clicar em Poupa pra mim
    [Tags]     CT-020    SZERO-681    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct20}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Poupa pra mim"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT21 - Validar transbordo ao clicar em Cashback
    [Tags]     CT-021    SZERO-683    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct21}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Cashback"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT22 - Validar transbordo ao clicar em Cancelar conta
    [Tags]     CT-022    SZERO-687    vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct22}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em informações e serviço
    E seleciono a opção "Cancelar conta"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

# CT23 - Validar transbordo no menu de Compra não reconhecida
#     [Tags]     CT-023   SZERO-693   vinicius.franca
#     Dado que realizei uma pesquisa na duda                           ${transbordo.cpf}    ${transbordo.senha}    ${transbordo.pesquisar_contestar}
#     Quando clico na opção "Compra não reconhecida"
#     E seleciono a opção "Falar com atendente"
#     Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT24 - Validar transbordo no menu de Pensão
    [Tags]     CT-024   SZERO-713   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct24}    ${transbordo.senha}    ${transbordo.pesquisar_pagar_pensao}
    Quando clico no botão                                            ${transbordo.falar_com_atendente}
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT25 - Validar transbordo ao clicar em Preciso de orientações para investir
    [Tags]     CT-025   SZERO-642   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct25}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção "Preciso de orientações para investir"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp 

CT26 - Validar transbordo ao clicar em O app está apresentando erros
    [Tags]     CT-026   SZERO-689   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct26}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em app apresentando erro
    E seleciono a opção de "Agora não"                               ${transbordo.agora_nao}
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT27 - Validar transbordo ao clicar em Informações sobre meu investimento
    [Tags]     CT-027   SZERO-649   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct27}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção de "Informações sobre meu investimento"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT28 - Validar transbordo ao clicar em Não consigo sacar investimento
    [Tags]     CT-028   SZERO-666   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct28}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção de "Não consigo sacar investimento"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT29 - Validar transbordo ao clicar em Como sacar um investimento
    [Tags]     CT-029   SZERO-653   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct29}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção de "Como sacar um investimento"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT30 - Validar transbordo ao clicar em Dúvidas no Cadastro
    [Tags]     CT-030   SZERO-657   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct30}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção de "Dúvidas no Cadastro"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT31 - Validar transbordo ao clicar em Não consigo investir
    [Tags]     CT-031   SZERO-661   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct31}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção de "Não consigo investir"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT32 - Validar transbordo ao clicar em outro motivo
    [Tags]     CT-032   SZERO-671   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct32}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em investimento
    E seleciono a opção "Outro motivo"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT33 - Validar transbordo ao clicar em A Duda não entendeu
    [Tags]     CT-033   SZERO-691   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct33}    ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando em duda nao entendeu
    E seleciono a opção de "Agora não"                               ${transbordo.agora_nao}
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT34 - Validar transbordo no menu de Veio o cartão errado
    [Tags]     CT-034   SZERO-695   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct34}    ${transbordo.senha}    ${transbordo.veio_cartao_errado}
    Quando clico em falar com atendente
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT35 - Validar transbordo no menu de Assalto
    [Tags]     CT-035   SZERO-715   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct35}    ${transbordo.senha}    ${transbordo.pesquisar_assalto}
    Quando clico em falar com atendente
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT36 - Validar transbordo no menu de Ajuda sobre o pix
    [Tags]     CT-036   SZERO-717   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct36}    ${transbordo.senha}    ${transbordo.pesquisa_ajuda_sobre_pix}
    Quando clico em falar com BMG
    E seleciono a opção "Atendimento por WhatsApp"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT37 - Validar transbordo no menu de Como cancelar a minha conta
    [Tags]     CT-037   SZERO-721   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct37}    ${transbordo.senha}    ${transbordo.pesquisar_como_cancelar}
    Quando clico em quero falar com alguem
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT38 - Validar Agora não no fluxo de transbordo
    [Tags]     CT-038   SZERO-724   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct38}          ${transbordo.senha}    ${transbordo.pesquisar_humano}
    Quando clico em app apresentando erro
    E clico na opção de "Agora não"
    Então vejo a mensagem de despedida da Duda
    E devo visualizar o botão "Falar com a Duda"

CT39 - Validar transbordo no menu de Contatos
    [Tags]     CT-039   SZERO-697   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct39}    ${transbordo.senha}    ${transbordo.pesquisar_contatos}
    E clico no botão "Exclusivo para Investimento" com swipe lateral
    E seleciono a opção "Falar com especialista"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT40 - Validar o transbordo do menu Ativar token
    [Tags]     CT-040   SZERO-829   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct40}    ${transbordo.senha}    ${transbordo.pesquisar_ativar_token}
    Quando clico no botão "Falar com atendente"
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT41 - Validar transbordo no menu Opção de senhas
    [Tags]     CT-041   SZERO-726   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct41}    ${transbordo.senha}    ${transbordo.pesquisar_Opção_de_senhas}
    Quando clico no botão "Falar com um especialista" com swipe lateral
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT42 - Validar transbordo no menu Solicitar segunda via de cartão Bmg Card
    [Tags]     CT-042   SZERO-750   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_cartao_bloqueado}     ${transbordo.senha}    ${transbordo.pesquisar_segunda_via}  
    Quando clico em falar com atendente
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT43 - Validar transbordo no menu de Não quero cartão
    [Tags]     CT-043   SZERO-699   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct43}     ${transbordo.senha}    ${transbordo.pesquisar_nao_quero_cartao}  
    Quando clico em falar com atendente
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

CT44 - Validar transbordo no menu de Cartão adicional
    [Tags]     CT-044   SZERO-701   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${transbordo.cpf_ct44}     ${transbordo.senha}    ${transbordo.pesquisar_cartao_adicional}  
    Quando clico em pedir cartao adicional
    E seleciono a opção "Cartão adicional não chegou"
    Quando clico em falar com atendente
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

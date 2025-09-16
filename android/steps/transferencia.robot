*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que eu acesse a opção "Transferir dinheiro"
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha} 
    Acessar Transferências da tela Home

Dado que eu acesse a opção "Transferir dinheiro" após validar Token SMS
    [Arguments]                              ${cpf}      ${senha}
    Logar no app validando Token SMS         ${cpf}      ${senha} 
    Acessar Transferências da tela Home

Dado que estou na tela home após validar token SMS
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS    ${cpf}    ${senha}

Dado que realizei um agendamento
    [Arguments]    ${cpf}    ${senha}
    Dado que eu acesse a opção "Transferir dinheiro"                ${transferencia.cpfAgendamentos}       ${transferencia.senha}
    E seleciono um contato favorito
    E seleciono para agendar a transferencia
    E seleciono a data e o valor da transferência                   ${transferencia.valor_10}
    Quando confirmo a transferência 
    Então devo visualizar a mensagem    ${transferencia.msg_agendamento_sucesso}      
    Clicar no botao    ${TRANSFERIR_BTN_TOP_FECHAR}
    
###QUANDO
Quando eu cadastrar os dados do novo favorecido
    [Arguments]                      ${tipo_conta}    ${titularidade}
    ${agencia}        FakerLibrary.Numerify    0%%%   
    ${conta}          FakerLibrary.Numerify    %%%%%%%
    ${digito}         FakerLibrary.Numerify    %
    ${nome}           FakerLibrary.Name
    ${cpf_cnpj}       FakerLibrary.cpf
    ${email}          FakerLibrary.email

    Set Test Variable    ${AGENCIA}             ${agencia}    
    Set Test Variable    ${CONTA}               ${conta}    
    Set Test Variable    ${DIGITO}              ${digito}    
    Set Test Variable    ${NOME}                ${nome}    
    Set Test Variable    ${CPF_CNPJ}            ${cpf_cnpj}
    Set Test Variable    ${EMAIL}               ${email}

    Preencher dados bancários      ${tipo_conta}    ${AGENCIA}    ${CONTA}    ${DIGITO}    ${titularidade}
    Swipe para baixo
    Preencher dados outra titularidade    ${NOME}          ${CPF_CNPJ}          ${EMAIL}
    Swipe para baixo
    Continuar transferência
Quando eu cadastro um favorecido com 0 no cpf 
    [Arguments]                      ${tipo_conta}    ${titularidade}
    ${agencia}        FakerLibrary.Numerify    0%%%   
    ${conta}          FakerLibrary.Numerify    %%%%%%%
    ${digito}         FakerLibrary.Numerify    %
    ${nome}           FakerLibrary.Name
    ${cpf_cnpj}       FakerLibrary.Numerify    06655280001
    ${email}          FakerLibrary.email

    Set Test Variable    ${AGENCIA}             ${agencia}    
    Set Test Variable    ${CONTA}               ${conta}    
    Set Test Variable    ${DIGITO}              ${digito}    
    Set Test Variable    ${NOME}                ${nome}    
    Set Test Variable    ${CPF_CNPJ}            ${cpf_cnpj}
    Set Test Variable    ${EMAIL}               ${email}

    Preencher dados bancários      ${tipo_conta}    ${AGENCIA}    ${CONTA}    ${DIGITO}    ${titularidade}
    Swipe para baixo
    Preencher dados outra titularidade    ${NOME}          ${CPF_CNPJ}          ${EMAIL}
    Swipe para baixo
    Salva conta para futuras transferências
    Continuar transferência
Quando eu cadastrar os dados do novo favorecido com cpf fixo
    [Arguments]                      ${tipo_conta}    ${titularidade}
    ${agencia}        FakerLibrary.Numerify    0%%%   
    ${conta}          FakerLibrary.Numerify    %%%%%%%
    ${digito}         FakerLibrary.Numerify    %
    ${nome}           FakerLibrary.Name
    ${cpf_cnpj}       FakerLibrary.Numerify    str = 49752221084
    ${email}          FakerLibrary.email

    Set Test Variable    ${AGENCIA}             ${agencia}    
    Set Test Variable    ${CONTA}               ${conta}    
    Set Test Variable    ${DIGITO}              ${digito}    
    Set Test Variable    ${NOME}                ${nome}    
    Set Test Variable    ${CPF_CNPJ}            ${cpf_cnpj}
    Set Test Variable    ${EMAIL}               ${email}

    Preencher dados bancários      ${tipo_conta}    ${AGENCIA}    ${CONTA}    ${DIGITO}    ${titularidade}
    Swipe para baixo
    Preencher dados outra titularidade    ${NOME}          ${CPF_CNPJ}          ${EMAIL}
    Swipe para baixo
    Continuar transferência
Quando pesquisar na duda
    [Arguments]    ${pesquisar}
    Sleep    5
    Acessar duda
    Log    PESQUISAR NA DUDA
    Pesquisar na Duda      ${pesquisar}
Quando selecionar um favorecido de outra titularidade
    [Arguments]    ${valor}
    Selecionar Favorecido                       ${transferencia.nome_favorecido}
    Clicar no botao                             ${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA} 
    Selecionar quando transferir                ${TRANSFERIR_BTN_TRANSFERIR_HOJE}
    Inserir valor transferencia                 ${TRANSFERIR_CAMPO_VALOR}           ${valor}
    Swipe para baixo
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token
   
Quando selecionar um favorecido  
    [Arguments]    ${valor}
    Clicar no botao                             ${TRANSFERIR_TXT_VIEW_FAVORECIDO} 
    Clicar no botao                             ${TRANSFERIR_TXT_FAVORECIDO_DADOS_CONTA}
    Clicar no botao                             ${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA} 
    Selecionar quando transferir                ${TRANSFERIR_BTN_TRANSFERIR_HOJE}
    Inserir valor transferencia                 ${TRANSFERIR_CAMPO_VALOR}           ${valor}
    Swipe para baixo
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Validar token durante transferência
    Wait Until Page Does Not Contain Element    ${PIX_BTN_TOKEN_LOADING}

E devo excluir o favorecido
    Clicar no botao                             ${TRANSFERIR_BTN_PROXIMO}  
    Clicar no botao                             ${TRANSFERIR_BTN_EDITAR_FAVORECIDO}
    Swipe Up to element                         ${TRANSFERIR_BTN_EXCLUIR_FAVORECIDO}      
    Clicar no botao                             ${TRANSFERIR_BTN_EXCLUIR_FAVORECIDO} 
 
E realizar outra transferência com o mesmo valor
    Voltar para home após concluir transferência
    Swipe para encontrar elemento         90      40      10      40      100        ${TRANSFERIR_VIEW_HOME}
    Verificar se elemento está visível    ${TRANSFERIR_VIEW_HOME_TITLE}
    Quando selecionar um favorecido de outra titularidade           ${transferencia.valor_15}

Quando eu realizar a transferência para favorecido com sucesso
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}
    Preencher dados bancários    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
    Inserir valor aleatório e finalizar transferência
    Validar Token - SMS
    Sleep    5
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR}
    Clicar no botao                            ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token

Quando valido os dados e confirmo a transferência
    Ver dados de confirmacao de transferência    ${NOME}    ${CPF_CNPJ}    ${AGENCIA}    ${CONTA}    ${DIGITO}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Validar token durante transferência

Quando confirmo a transferência 
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Validar token durante transferência

Quando eu realizar a transferência para mesma titularidade
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}    ${valor}
    Transferir valor para outra conta de mesma titularidade        ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}    ${valor}

Quando eu realizar a transferência para conta BMG
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}    ${valor}
    Transferir valor aleatório para outra conta do BMG    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}    ${valor}
Quando seleciono o banco para fazer a transferência
    Clicar no botao                ${TRANSFERIR_BTN_NOME_BANCO}

E realizo as validações necessarias
    Validar Token - SMS
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token    

Quando eu realizar a transferência para favorecido com conta pagamento de outro banco com sucesso
    Transferir valor aleatório para favorecido de outro banco    ${TRANSFERIR_FAVORECIDO}    ${transferencia.valor_14}

Quando eu cadastrar os dados do novo favorecido com 9 dígitos
    [Arguments]                      ${tipo_conta}    ${titularidade}
    ${agencia}        FakerLibrary.Numerify    %%%%   
    ${conta}          FakerLibrary.Numerify    %%%%%%%%%
    ${digito}         FakerLibrary.Numerify    %
    ${nome}           FakerLibrary.Name
    ${cpf_cnpj}       FakerLibrary.cpf
    ${email}          FakerLibrary.email

    Set Test Variable    ${AGENCIA}             ${agencia}    
    Set Test Variable    ${CONTA}               ${conta}    
    Set Test Variable    ${DIGITO}              ${digito}    
    Set Test Variable    ${NOME}                ${nome}    
    Set Test Variable    ${CPF_CNPJ}            ${cpf_cnpj}
    Set Test Variable    ${EMAIL}               ${email}

    Preencher dados bancários      ${tipo_conta}    ${AGENCIA}    ${CONTA}    ${DIGITO}    ${titularidade}
    Preencher dados outra titularidade    ${NOME}          ${cpf_cnpj}         ${EMAIL}
    Swipe para baixo
    Continuar transferência

Quando inserir dados de uma conta que já foi cadastrada como "Meus favoritos"
    [Arguments]                                          ${tipo_conta}    ${titularidade}    ${valor}       ${cpf_cnpj}  ${NOME}     ${email}     ${agencia}    ${conta}    ${digito}
    E seleciono a opção "Outra conta"
    Cadastrar favorecido já existente                    ${tipo_conta}    ${titularidade}    ${cpf_cnpj}    ${NOME}      ${email}    ${agencia}   ${conta}      ${digito}
    E seleciono para continuar a tranferencia
    E seleciono para agendar a transferencia
    E seleciono a data e o valor da transferência        ${valor}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Validar token durante transferência

###E
E seleciono a opção "Outra conta"
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}

E seleciono um contato favorito
    Clicar no botao    ${TRANSFERIR_SELECIONAR_FAVORITO} 
    Clicar no botao    ${TRANSFERIR_CLICAR_CONTATO}
    Clicar no botao    ${TRANSFERIR_CONTINUAR_TRANSFERENCIA}   

E seleciono para continuar a tranferencia
    Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR_COM_TRANSFERENCIA}

E seleciono continuar com valor
    Clicar no botao                     ${TRANSFERIR_BTN_HOJE}
    Verificar se elemento está visível    ${TRANSFERIR_CAMPO_VALOR}
    Input Text    ${TRANSFERIR_CAMPO_VALOR}    ${transferencia.valor_10}
    Clicar no botao                     ${TRANSFERIR_BTN_HOJE}

E seleciono para agendar a transferencia
    Clicar no botao                    ${TRANSFERIR_BTN_AGENDAR_TRANSFERENCIA} 

E seleciono a data e o valor da transferência
    [Arguments]            ${valor}
    Selecionar data daqui uma semana        ${valor}

E seleciono a opção repetir transferência
    Selecionar Repetir transferência

Então devo visualizar o modal informando sobre esta segunda tentativa com o mesmo valor
    Verificar se elemento está visível    ${TRANSFERENCIA_TXT_REPETIDA}
    Validar mensagem                      ${transferencia.mensagem.refazer_transferencia}
    
E informo os dados da conta 
    [Arguments]    ${tipo_conta}    ${titularidade}
    E seleciono a opção "Outra conta"
    Quando eu cadastrar os dados do novo favorecido com 9 dígitos    ${tipo_conta}    ${titularidade}
    E seleciono para continuar a tranferencia
    E seleciono continuar com valor

###ENTAO
Então confirmo os dados da transferencia
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Validar Token - SMS
    Sleep                                       5
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token
    Então devo visualizar a mensagem            ${mensagem.agendamento_realizado}
Então devo realizar o agendamento com sucesso 
    E seleciono para continuar a tranferencia
    E seleciono para agendar a transferencia
    E seleciono a opção repetir transferência
    E seleciono a data e o valor da transferência                   ${transferencia.valor_10}
    Swipe para baixo
    Clicar no botao                                                 ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Validar Token - SMS
    Swipe para baixo
    Clicar no botao                                                 ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token
    Então devo visualizar a mensagem                                ${mensagem.agendamento_realizado}
Então visualizo os agendamentos
    Do Swipe By Percent     50     50     50    70  2000
    Verificar se elemento está visível    ${DUDA_VER_AGENDAMENTOS}

E devo conseguir acessar o fluxo de transferência através do comprovante
    Clicar no botao    ${TRANSFERIR_BTN_NOVA_TRANSF}
    Wait Until Element Is Visible    ${TRANSFERIR_BTN_FAVORECIDOS}
    
Então devo visualizar o comprovante de transferência
    Wait Until Element Is Visible    ${TRANSFERIR_TXT_COMPROVANTE_TRANSFERENCIA}

Então o app deverá realizar a transferência com sucesso
    Wait Until Element Is Visible    ${TRANSFERIR_TXT_TRANSF_SUCESSO}

Então o app devera realizar a transferencia 
    Wait Until Element Is Visible    ${TRANSFERIR_TXT_TRANSF_SUCESSO}

Então o app não deve exibir na lista de favorecidos cadastro com duplicidade
    Verificar se o texto está visível                   Realizar nova transferência
    Clicar no texto                                     Realizar nova transferência                     
    Wait Until Page Does Not Contain Element           ${TRANSFERIR_TXT_CADASTRO_DUPLICADO}

Quando clicar na opção 'Editar' favorecido
    Editar favorecido		${TRANSFERIR_BTN_FAVORECIDO}

Então devo conseguir editar os dados
    Verificar se elemento está visível    ${TRANSFERIR_TXT_SUCESSO_EDICAO}	

E visualizo o modal pix 
    Então devo visualizar a mensagem                                        ${mensagem.fazer_pix}

E verifico os dados da recorrencia
    Verificar se elemento está visível                   ${TRANSFERIR_TEXTO_RECORRENCIA}
    Verificar se elemento está visível                    ${TRANSFERIR_BTN_2_MESES}
E preencho os dados do agendamento da transferencia
    E seleciono para continuar a tranferencia
    E seleciono para agendar a transferencia
    E seleciono a opção repetir transferência
    E seleciono a data e o valor da transferência                   ${transferencia.valor_13}
    E verifico os dados da recorrencia

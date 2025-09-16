*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que acessei a home do PIX
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix

Dado que acessei a home do PIX sem token válido
    [Arguments]     ${cpf}    ${senha}
    Logar no app    ${cpf}    ${senha}
    Acessar area Pix

Dado que acessei a funcionalidade de Enviar PIX
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar Enviar Pix

Dado que estou na tela de Revisão com contato cadastrado
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar Enviar Pix
    Clicar no botao    ${PIX_CONTATO_LEONARDO}
    Clicar no botao    ${PIX_BTN_CHAVE_CONTATO}
    Clicar no botao    ${PIX_BTN_VALOR_20}
    Continuar para revisão PIX

Dado que possuo um PIX agendado
    [Arguments]    ${cpf}    ${senha}
    Dado que acessei a funcionalidade de Enviar PIX    ${cpf}    ${senha}
    Quando faço um pix e clico em agendar o pagamento
    Então realizo o agendamento do PIX com sucesso

Dado que estou no fluxo de cadastro "Contato Pix”
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar cadastro de contato Pix

Dado que estou no fluxo de cadastro "Contato Pix” por "Agência e Conta"
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar cadastro de contato Pix
    Clicar no botao    ${PIX_BTN_CONTATO_AGENCIA_CONTA}

Dado estou na home do Pix
    [Arguments]    ${cpf}    ${senha}
    Logar no app   ${cpf}    ${senha}
    Acessar area Pix

Dado estou na tela Meus contatos PIX
    [Arguments]    ${cpf}    ${senha}
    Dado estou na home do Pix   ${cpf}    ${senha}
    Quando clico no menu “Meus contatos Pix”

Dado estou na home do Pix conta PJ
    [Arguments]    ${cpf}    ${senha}
    Logar no app selecionando conta PJ   ${cpf}    ${senha}
    Acessar area Pix

Dado estou na home do Pix com cliente que realizou pix
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Fazer pix com chave    ${pix.chave_cpf}    100
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_MINHA_CONTA_CONCLUSAO}
    Wait Until Element Is Visible    ${HOME_BTN_VER_EXTRATO}
    Acessar area Pix

Dado que estou na tela “Valor do Pix”
    [Arguments]    ${cpf}    ${senha}
    Dado que acessei a funcionalidade de Enviar PIX    ${cpf}    ${senha}
    Inserir chave pix e continuar    ${pix.chave_aleatoria}

Dado que estou na tela de Revisão
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na tela “Valor do Pix”    ${cpf}    ${senha}
    Inserir valor pix e continuar    ${pix.valor_pix_100}

Dado que estou na tela de Revisão do PIX
    [Arguments]    ${cpf}    ${senha}    ${chave}
    Dado que acessei a funcionalidade de Enviar PIX    ${cpf}    ${senha}
    Inserir chave pix e continuar    ${chave}
    Inserir valor pix e continuar    ${pix.valor_pix_100}

Dado que estou na tela de sucesso do envio do Pix
    [Arguments]    ${cpf}    ${senha}    ${chave}
    Dado que estou na tela de Revisão do PIX    ${cpf}    ${senha}    ${chave}
    Clicar em Enviar Pix na tela de revisao final
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}
    Validar mensagem de pix realizado com sucesso

Dado que realizo um PIX de valor aleatório com sucesso
    [Arguments]    ${cpf}    ${senha}    ${chave}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    ${valor_pix}=    Numerify    text=%#,##
    Set Global Variable    ${valor_pix}
    Fazer pix com chave    ${chave}    ${valor_pix}

Dado que estou na tela "Cadastrar novo contato Pix"
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar cadastro de contato Pix

Dado que estou na tela de informar o código Copia e Cola
    [Arguments]    ${cpf}    ${senha}
    Dado que acessei a home do PIX    ${cpf}    ${senha}
    Clicar no botao    ${PIX_BTN_PAGAR_QRCODE}
    Aceitar permissao da camera
    Clicar no botao    ${PIX_BTN_TELA_COPIA_COLA}

Dado que estou na tela Informações do contato
    [Arguments]    ${cpf}    ${senha}    ${nome_contato}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento por coordenadas    320    400    70    400    500    ${PIX_BTN_MEUS_CONTATOS}
    Selecionar o contato Pix    ${nome_contato}

Dado que estou na tela de Cadastro de chave Pix
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}

Dado que possuo uma chave aleatória cadastrada
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}
    IF    '${status}' == '${true}'
        Clicar no botao    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}
    ELSE IF    '${status}' == '${false}'
        Cadastrar chave do usuario    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}
        Clicar no botao    ${PIX_BTN_FECHAR_TELA_CHAVE_CRIADA}
        Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
        Clicar no botao    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}
    END
    Verificar se elemento está visível    ${PIX_BTN_EXCLUIR_CHAVE}

Dado que estou na tela de Cadastro de chave Pix sem chave aletória cadastrada
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}
    IF  '${status}' == '${true}'
        Clicar no botao    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}
        Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE}
        Clicar no botao    ${PIX_BTN_SIM_QUERO_EXCLUIR}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
        Clicar no botao    ${PIX_BTN_OK_ENTENDI}
        Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
        Page Should Not Contain Element    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}
    END

Dado que estou na home do app com conta bloqueada para débito
    [Arguments]     ${cpf}    ${senha}
    Logar no app    ${cpf}    ${senha}

Dado que estou na tela de sucesso de um agendamento de qr code
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na tela de informar o código Copia e Cola    ${cpf}    ${senha}
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_com_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_VALOR}
    Swipe para encontrar elemento    50    75    50    10    500    ${PIX_TOGGLE_OFF}
    Continuar para revisão PIX
    Swipe para encontrar elemento    50    75    50    10    500    ${PIX_BTN_ENVIAR_PIX}
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}

Dado que estou na tela de sucesso de um pagamento de qr code
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na tela de informar o código Copia e Cola    ${cpf}    ${senha}
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_com_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_VALOR}
    Continuar para revisão PIX
    Swipe para encontrar elemento    50    50    50    1    500    ${PIX_BTN_ENVIAR_PIX}
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}

Dado que estou na tela inserir chave pix
    [Arguments]    ${cpf}    ${senha}   
    Dado que acessei a funcionalidade de Enviar PIX    ${cpf}    ${senha}

Dado que acessei a funcionalidade de Receber PIX
    [Arguments]    ${cpf}    ${senha}
    Dado estou na home do Pix    ${cpf}    ${senha}
    Clicar no botao    ${PIX_BTN_RECEBER_PIX}

Dado que acessei a funcionalidade de Receber PIX no app do BMG
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Clicar no botao    ${PIX_BTN_RECEBER_PIX}

Dado que estou na tela de Cadastro de chave Pix sem chave CPF cadastrada
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Run Keyword And Ignore Error    Pular tela "Nenhuma chave Pix cadastrada"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_CHAVE_CPF_ATIVA}
    IF  '${status}' == '${true}'
        Clicar no botao    ${PIX_BTN_CHAVE_CPF_ATIVA}
        Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE}
        Clicar no botao    ${PIX_BTN_SIM_QUERO_EXCLUIR}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
        Clicar no botao    ${PIX_BTN_OK_ENTENDI}
        Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
        Page Should Not Contain Element    ${PIX_BTN_CHAVE_CPF_ATIVA}
    END

Dado que possuo uma chave CPF cadastrada
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_CHAVE_CPF_ATIVA}
    IF    '${status}' == '${true}'
        Clicar no botao    ${PIX_BTN_CHAVE_CPF_ATIVA}
    ELSE IF    '${status}' == '${false}'
        Cadastrar chave do usuario    ${PIX_BTN_CADASTRAR_CHAVE_CPF}
        Clicar no botao    ${PIX_BTN_FECHAR_TELA_CHAVE_CRIADA}
        Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
        Clicar no botao    ${PIX_BTN_CHAVE_CPF_ATIVA}
    END
    Verificar se elemento está visível    ${PIX_BTN_EXCLUIR_CHAVE}

Dado que estou na tela de Cadastro de chave Pix sem chave numero de celular cadastrada
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_CHAVE_CELULAR_ATIVA}
    IF  '${status}' == '${true}'
        Clicar no botao    ${PIX_BTN_CHAVE_CELULAR_ATIVA}
        Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE}
        Clicar no botao    ${PIX_BTN_SIM_QUERO_EXCLUIR}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
        Clicar no botao    ${PIX_BTN_OK_ENTENDI}
        Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
        Page Should Not Contain Element    ${PIX_BTN_CHAVE_CELULAR_ATIVA}
    END

Dado que estou na tela de Cadastro de chave Pix sem chave email cadastrada
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS   ${cpf}    ${senha}
    Acessar area Pix
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_CHAVE_EMAIL_ATIVA}
    IF  '${status}' == '${true}'
        Clicar no botao    ${PIX_BTN_CHAVE_EMAIL_ATIVA}
        Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE}
        Clicar no botao    ${PIX_BTN_SIM_QUERO_EXCLUIR}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
        Clicar no botao    ${PIX_BTN_OK_ENTENDI}
        Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
        Page Should Not Contain Element    ${PIX_BTN_CHAVE_EMAIL_ATIVA}
    END

####QUANDO
Quando informo um código com valor de pagamento predefinido
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_com_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_VALOR}
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_FORMA_PAGAMENTO}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_FORMA_PAGAMENTO}
    Swipe para encontrar elemento    50    50    50    1    500    ${PIX_BTN_ENVIAR_PIX}
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}

Quando informo um código com valor de pagamento predefinido e sigo até a tela de revisão
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_com_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_VALOR}
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_FORMA_PAGAMENTO}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_FORMA_PAGAMENTO}

Quando colo o código do qr code estático
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_com_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_VALOR}

Quando informo um código sem valor de pagamento predefinido
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_sem_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_VALOR}
    Inserir texto      ${PIX_BTN_VALOR_PIX}       ${pix.valor_pix_100}
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_CONTINUAR_REVISAO}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_CONTINUAR_REVISAO}
    Swipe para encontrar elemento    50    50    50    1    500    ${PIX_BTN_ENVIAR_PIX}
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}

Quando seleciono a opção de pagar com QR code
    Clicar no botao    ${PIX_BTN_PAGAR_QRCODE}
    Aceitar alertas se visivel na tela    Allow    Permitir    OK    Ok
    Clicar no botao    ${PIX_BTN_TELA_COPIA_COLA}

Quando clico no botão Pagar com QR Code da home PIX
    Clicar no botao    ${PIX_BTN_PAGAR_QRCODE}

Quando informo um código do pix sem valor
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_sem_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

Quando faço um pix e clico em agendar o pagamento
    Inserir chave pix e continuar    ${pix.chave_aleatoria}
    ${valor_pix}=    Numerify    %,%%
    Set Global Variable    ${valor_pix}
    Inserir valor pix, agendar o pagamento e continuar    ${valor_pix}

Quando faço um pix acima do valor limite da transação da conta e clico em agendar o pagamento
    Inserir chave pix e continuar    ${pix.chave_aleatoria}
    Inserir valor pix, agendar o pagamento e continuar    ${pix.valor_pix_15000}

Quando seleciono uma transação PIX que tenho agendada
    Swipe para encontrar elemento    50    80    50    20    500    ${RECARGA_BTN_MINHA_CONTA}
    Clicar no botão até ele não estar mais visível    ${HOME_BTN_VER_EXTRATO}
    Clicar no botao    ${PIX_BTN_EXTRATO_FUTURO}
    ${agendamento}=    Set Variable    xpath=//XCUIElementTypeStaticText[contains(@name,"${valor_pix}")]
    Swipe para encontrar elemento duda    50    80    50    20    500    ${agendamento}

Quando sigo o fluxo de envio de pix até a tela de revisão
    Acessar enviar pix
    Inserir chave pix e continuar    ${pix.chave_aleatoria}
    ${valor_pix}=    Numerify    %%
    Inserir valor pix e continuar    ${valor_pix}
    Clicar em Enviar Pix na tela de revisao final

Quando clico no menu “Meus contatos Pix”
    Swipe para encontrar elemento por coordenadas    320    400    70    400    500    ${PIX_BTN_MEUS_CONTATOS}

Quando preencho todos os campos da tela
    Preencher os dados bancários cadastro pix    BMG    ${PIX_BTN_BANCO_BMG}    0001    102934     0    João Silva    39115131866

Quando pesquiso por nome ou código da instituição
    Inserir texto      ${PIX_CAMPO_ESCOLHER_BANCO}    BMG

Quando realizo o agendamento do PIX com sucesso
    Quando faço um pix e clico em agendar o pagamento
    Então realizo o agendamento do PIX com sucesso

Quando clico no botão "Extrato e Devolução" da home Pix
    Clicar no botao    ${PIX_BTN_VER_MEU_EXTRATO}

Quando seleciono o contato pix com a chave Agencia e Conta cadastrado
    Clicar no botao    ${PIX_BTN_CONTATO_THALEZHML}
    Clicar no botao    ${PIX_BTN_AGENCIA_CONTATO}

Quando seleciono o contato pix
    clicar no botao    ${PIX_BTN_SELECT_CONTATO}
    Clicar no botao    ${PIX_BTN_AGENCIA_CONTATO}

Quando faço um pix acima do valor na conta e clico em agendar o pagamento
    Inserir chave pix e continuar    ${pix.chave_cpf}
    Inserir valor pix, agendar o pagamento e continuar    ${pix.valor_pix_15000}

Quando clico no botão “Ajuda”
    Clicar no botao    ${PIX_BTN_AJUDA_VALOR_PIX}

Quando seleciono/insiro um valor maior de R$ 0,00
    Clicar no botao    ${PIX_BTN_VALOR_20}
Quando informo um CPF/CNPJ inválidos
    Wait Until Element Is Visible    ${PIX_CAMPO_AGENCIA}
    Fechar teclado
    Swipe Up
    Inserir texto    ${PIX_INPUT_BANCO_CPF_CNPJ}     ${pix.cnpj_invalido}

Quando faço um pix hoje com chave CPF válida
    Fazer pix com chave    ${pix.chave_cpf}    ${pix.valor_pix_100}

Quando pesquiso pelo nome ou parte do nome do contato
    Inserir texto    ${PIX_INPUT_DESTIN}    carlos

Quando insiro o nome, parte do nome ou parte dos dados de um chave na qual o favorecido não encontra-se na lista
    Inserir texto    ${PIX_INPUT_DESTIN}    antonio

Quando clico no ícone do qr code
    Clicar no botao    ${PIX_BTN_QRCODE_ENVIAR_PIX}

Quando clico no lápis para editar o contato
    Clicar no botao    ${PIX_BTN_EDITAR_CONTATO}

Quando clico no botão "Ver minhas chaves"
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"

Quando verifico a label "Selecione a chave para enviar"
    Wait Until Page Contains    ${pix.mensagem.label_contato_pix_chaves}

Quando clico no botão "Cadastrar nova chave Pix"
    Swipe para baixo
    Clicar no botao   ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Clicar no botao   ${PIX_BTN_CADASTRAR_NOVA_CHAVE}

Quando clico para cadastrar chave E-mail
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_EMAIL}

Quando clico para cadastrar chave Número de Celular
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_CELULAR}

Quando acesso a tela Enviar Pix
    Clicar no botao    ${PIX_BTN_ENVIAR_PIX_HOME_PIX}

Quando clico para excluir a chave
    Quando clico no lápis para editar o contato
    E clico na lixeira para deletar o contato
    Clicar no botao    ${PIX_BTN_APAGAR_CHAVE_CONTATO}

Quando tento realizar um pix
    Acessar enviar pix

Quando informo um valor e clico no botão "Continuar para revisão"
    Inserir valor pix e continuar    ${pix.valor_pix_100}

Quando insiro um email válido
    Inserir texto    ${PIX_INPUT_DESTIN}    ${pix.chave_email_valido}

Quando verifico o card "Chave selecionada"
    Do Swipe By Percent     50    90    50    10    500
    Verificar se elemento está visível    ${PIX_TXT_CHAVE_SELECIONADA_REVISAO}

Quando excluo a chave
    Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE}
    Clicar no botao    ${PIX_BTN_SIM_QUERO_EXCLUIR}
    Digitar a senha    @{caracteres_senha}

Quando insiro um <número> que esteja na formatação de uma chave CPF
    Inserir texto    ${PIX_INPUT_DESTIN}    ${pix.mensagem.cpf_ct47}

Quando cadastro uma chave aleatória
    Cadastrar chave do usuario    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}

Quando cadastro uma chave numero de celular
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_CELULAR}
    ${gerar_numero}=    Numerify    text=######
    ${numero}=    Set Variable    11999${gerar_numero}
    ${numero_formatado}     Set Variable        +55${numero}
    Inserir texto    ${PIX_INPUT_DESTIN}    ${numero}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRO}
    Digitar a senha    @{caracteres_senha}
    Cadastrar chave pix utilizando token via base de dados    ${numero_formatado}

Quando cadastro uma chave email
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_EMAIL}
    ${email}    Free Email
    Inserir texto    ${PIX_INPUT_DESTIN}    ${email}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRO}
    Digitar a senha    @{caracteres_senha}
    Cadastrar chave pix utilizando token via base de dados    ${email}

Quando abro a funcionalidade de Enviar Pix
    Clicar no botao    ${PIX_BTN_HOME}
  
Quando insiro um cnpj válido com formatação
    Inserir texto    ${PIX_INPUT_DESTIN}    ${pix.cnpj_com_formatacao}

Quando insiro um cnpj válido sem formatação
    Inserir texto    ${PIX_INPUT_DESTIN}    ${pix.cnpj_sem_formatacao}

Quando insiro uma chave que pode ser numero celular ou CPF
    Inserir texto            ${PIX_INPUT_DESTIN}        ${pix.numero_celular_cpf}

Quando preencho a descrição
    Swipe para validar elemento    50    70    50    20    500    ${PIX_INPUT_DESTIN}
    Inserir texto    ${PIX_INPUT_DESTIN}    ${pix.mensagem.texto_descricao}

Quando clico no link Editar do card “Chave selecionada”
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_EDITAR_CHAVE}

Quando clico no botão Compartilhar comprovante
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_VER_COMPROVANTE_PIX}
    Verificar se elemento está visível    ${PAGAMENTOS_TXT_TITULO_COMPROVANTE}
    Swipe para encontrar elemento    50    70    50    20    500    ${HOME_BTN_COMPARTILHAR_CONTA}

Quando eu acesso o extrato da conta corrente
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_MINHA_CONTA_CONCLUSAO}
    Clicar no botao    ${HOME_BTN_VER_EXTRATO}

Quando clico na label “Toque para mostrar”
    Clicar no botao    ${RECARGA_BTN_MOSTRAR_SALDO}

Quando acesso a tela de "Cadastrar nova chave"
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Pular tela "Nenhuma chave Pix cadastrada"
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}

Quando eu realizo o login com o usuário recebedor
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_MINHA_CONTA_CONCLUSAO}
    Verificar se elemento está visível    ${HOME_BTN_MENU}
    Clicar no botao    ${HOME_BTN_MENU}
    Verificar se elemento está visível    ${HOME_BTN_ACESSO_RAPIDO}
    Swipe para encontrar elemento    20    80    20    10    500    ${HOME_BTN_SAIR_DO_APP}
    Fazer login            ${pix.chave_cpf}      ${pix.senha}
    Run Keyword And Ignore Error    Pular token
    Seguir para a home
    Validar que estou logado

Quando realizo a decodificação do QR Code
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_dinamico_pago}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

Quando insiro um telefone válido com o código do país
    [Arguments]    ${numero}
    Inserir texto            ${PIX_INPUT_DESTIN}        ${numero}

Quando insiro uma chave aleatória sem formatação
    [Arguments]    ${chave_aleatoria}
    Inserir texto            ${PIX_INPUT_DESTIN}        ${chave_aleatoria}

Quando verifico o card “Última transação”
    Quando o cliente clica em "minha conta"
    clicar no botao     ${PIX_BTN_HOME}
    Verificar se elemento está visível    ${PIX_TXT_ULTIMA_TRANSACAO}

Quando cadastro um QR code dinâmico
    Clicar no botao    ${PIX_BTN_QRCODE_DINAMICO}
    Clicar no botao    ${PIX_BTN_VALOR_20}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_CONTINUAR_PARA_PAGADOR}
    Inserir texto    ${PIX_CAMPO_NOME_PAGADOR_QRCODE}    ${pix.nome_valido}
    ${cpf}=    FakerLibrary.CPF
    Inserir texto    ${PIX_CAMPO_CPF_CNPJ_QRCODE}    ${cpf}
    Clicar no botao    ${PIX_BTN_CONTINUAR_MINHAS_CHAVES}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_GERAR_QRCODE}

Quando clico para realizar um QR Code estático
    Clicar no botao     ${PIX_BTN_QR_CODE_ESTATICO}
    
Quando cadastro um QR code dinâmico sem dados do pagador
    Clicar no botao    ${PIX_BTN_QRCODE_DINAMICO}
    Clicar no botao    ${PIX_BTN_VALOR_20}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_CONTINUAR_PARA_PAGADOR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_MINHAS_CHAVES}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_GERAR_QRCODE}

Quando agendo um PIX e pego a data do agendamento
    Clicar no botao    ${PIX_BTN_VALOR_20}
    Swipe para encontrar elemento    50    50    50    1    500    ${PIX_TOGGLE_OFF}
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_CONTINUAR_REVISAO}
    ${data_agendamento}=    Get Element Attribute    ${PIX_TXT_DATA_AGENDAMENTO}    value
    Set Global Variable    ${data_agendamento}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_CONTINUAR_REVISAO}

Quando clico para realizar um "QR Code dinâmico"
    Clicar no botao     ${PIX_BTN_QR_CODE_DINAMICO}

Quando clico para agendar o pagamento
    Clicar no botao    ${PIX_BTN_VALOR_20}
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_TOGGLE_OFF}
    ${data_agend_inicial}    Get Element Attribute    ${PIX_TXT_DATA_AGENDAMENTO}    value
    Set Global Variable    ${data_agend_inicial}
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_CALENDARIO_AGENDAMENTO}

Quando clico nas cápsulas de valores
    Clicar no botao    ${PIX_BTN_VALOR_20}
    Clicar no botao    ${PIX_BTN_VALOR_40}
    Clicar no botao    ${PIX_BTN_VALOR_50}
    Clicar no botao    ${PIX_BTN_VALOR_100}
    Clicar no botao    ${PIX_BTN_VALOR_150}
    Clicar no botao    ${PIX_BTN_VALOR_200}
    Element Should Be Visible    ${PIX_BTN_OUTRO_VALOR}

Quando faço a exclusão de uma das duas chaves
    Verificar se elemento está visível    ${PIX_BTN_EDITAR_CONTATO}
    ${status_chave}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${PIX_TXT_CHAVE_COM_MASCARA_MARIA}    timeout=5s
    IF    '${status_chave}' == '${true}'
        Clicar no botao   ${PIX_BTN_EDITAR_CONTATO}
        Clicar no botao   ${PIX_TXT_CHAVE_COM_MASCARA_MARIA_EXCLUIR}
        Clicar no botao   ${PIX_BTN_APAGAR_CHAVE_PIX}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
    ELSE
        Cadastrar chave CPF    ${pix.chave_cpf}
        Clicar no botao   ${PIX_BTN_EDITAR_CONTATO}
        Clicar no botao   ${PIX_TXT_CHAVE_COM_MASCARA_MARIA_EXCLUIR}
        Clicar no botao   ${PIX_BTN_APAGAR_CHAVE_PIX}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
    END

Quando faço a exclusão de uma chave única do contato
    ${status_contato}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${PIX_BTN_CONTATO_MARIA}    timeout=10s
    IF    '${status_contato}' == '${true}'
        Clicar no botao   ${PIX_BTN_CONTATO_MARIA}
        Clicar no botao   ${PIX_BTN_EDITAR_CONTATO}
        Clicar no botao   ${PIX_TXT_CHAVE_COM_MASCARA_MARIA_EXCLUIR}
        Clicar no botao   ${PIX_BTN_APAGAR_CHAVE_CONTATO}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.contato_pix_excluido}    timeout=120s
    ELSE
        Cadastrar novo contato PIX    ${pix.chave_cpf}
        Clicar no botao   ${PIX_BTN_EDITAR_CONTATO}
        Clicar no botao   ${PIX_TXT_CHAVE_COM_MASCARA_MARIA_EXCLUIR}
        Clicar no botao   ${PIX_BTN_APAGAR_CHAVE_CONTATO}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.contato_pix_excluido}    timeout=120s
    END

Quando faço a exclusão do contato
    ${status_contato}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${PIX_BTN_CONTATO_MARIA}    timeout=10s
    IF    '${status_contato}' == '${true}'
        Clicar no botao   ${PIX_BTN_CONTATO_MARIA}
        Clicar no botao   ${PIX_BTN_EDITAR_CONTATO}
        Clicar no botao   ${PIX_BTN_EXCLUIR_CONTATO}
        Clicar no botao   ${PIX_BTN_OK_EXCLUIR_CONTATO}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.contato_pix_excluido}    timeout=120s
    ELSE
        Cadastrar novo contato PIX    ${pix.chave_cpf}
        Clicar no botao   ${PIX_BTN_EDITAR_CONTATO}
        Clicar no botao   ${PIX_BTN_EXCLUIR_CONTATO}
        Clicar no botao   ${PIX_BTN_OK_EXCLUIR_CONTATO}
        Digitar a senha    @{caracteres_senha}
        Wait Until Page Contains    ${pix.mensagem.contato_pix_excluido}    timeout=120s
    END

Quando faço um pix para o mesmo CPF da conta
    [Arguments]    ${chave}
    Inserir chave pix e continuar    ${chave}
    Inserir valor pix e continuar    ${pix.valor_pix_100}
    Clicar em Enviar Pix na tela de revisao final

Quando cadastro uma chave CPF
    Cadastrar chave do usuario    ${PIX_BTN_CADASTRAR_CHAVE_CPF}

Quando tento cadastrar uma chave CPF
    Quando clico no botão "Ver minhas chaves"
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_CPF}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRAR}

###E
E finalizo o PIX
    Clicar em Enviar Pix na tela de revisao final
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}

E clico no ícone do “olho”
    Clicar no botao    ${PIX_BTN_ESCONDER_SALDO}

E digito a senha do pix errada
    Clicar em Enviar Pix na tela de revisao final
    Digitar a senha    @{caracteres_senha_errada}

E informo a senha eletrônica INCORRETA
    Digitar a senha    @{caracteres_senha_errada}

E digito minha senha incorretamente
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CANCELAR_AGENDAMENTO}
    Clicar no botao    ${PIX_BTN_CANCELAR_AGENDAMENTO_POPUP}
    Digitar a senha    @{caracteres_senha_errada}

E seleciono um banco
    Clicar no botao    ${PIX_SELECT_BANCO_BMG} 

E aciono a opção de "Ler novamente"
    Clicar no botao    ${PIX_BTN_LER_NOVAMENTE}

E clico na lixeira para deletar o contato
    Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE_CONTATO}

E o botão "Cadastrar nova chave"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}

E tento cadastrar a chave com código do e-mail errado
    ${email}=          Free Email
    Inserir texto      ${PIX_INPUT_DESTIN}    ${email}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRO}
    Digitar a senha    @{caracteres_senha}
    Digitar código email errado

E tento cadastrar a chave com código sms errado
    ${numero}=         Numerify    119%%%%%%%%
    Inserir texto      ${PIX_INPUT_DESTIN}    ${numero}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRO}
    Digitar a senha    @{caracteres_senha}
    Digitar código sms errado

E clico no botão "Pular"
    Clicar no botao    ${PIX_BTN_AJUDA_PULAR}

E informo o <email> com formato incorreto
    Inserir texto      ${PIX_INPUT_DESTIN}    teste@teste
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}

E informo o E-mail com espaços em branco
    Inserir texto      ${PIX_INPUT_DESTIN}    ${pix.email_invalido}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}

E consigo agendar o Pix
    Então realizo o agendamento do PIX com sucesso

E visualizo que ele se apresenta como uma chave CPF
    Verificar se elemento está visível    ${PIX_BTN_FAZER_PIX_CPF}

E acrescento dígitos para entrar na formatação de CNPJ
    Inserir texto    ${PIX_INPUT_DESTIN_PREENCHIDO}    ${pix.mensagem.cpf_ct47_cnpj}

E a mesma é apresentada com máscara, conforme o tipo de chave selecionada
    Verificar se elemento está visível    ${PIX_TXT_CHAVE_COM_MASCARA_MARIA}

E o botão “Ver minhas chaves”
    Swipe para validar elemento    50    70    50    20    500    ${PIX_BTN_VER_MINHAS_CHAVES}

E exibe as opções "E-mail", "Número de celular", "Chave aleatória" e "CNPJ"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_EMAIL}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_CELULAR}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_CNPJ}

E confirmo o pagamento
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_FORMA_PAGAMENTO}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_FORMA_PAGAMENTO}
    Swipe para encontrar elemento    50    50    50    1    500    ${PIX_BTN_ENVIAR_PIX}
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}

E o envio não foi realizado
    Verificar se elemento está visível    ${ESTORNO_PIX_NAO_ENVIADO}

E acesso o extrato da conta corrente
    Quando eu acesso o extrato da conta corrente

E possuo 5 chaves ativas ou pendentes
    Verificar se elemento está visível    ${PIX_TXT_MINHAS_CHAVES}

E realizo o fluxo sem passar um valor para o PIX
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_CONTINUAR_PARA_CHAVE}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA} 
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_GERAR_QRCODE}

E informo um valor para o QR code com pagador
    ${valor}=    Numerify    text=#,##
    ${valor}=    Set Variable    1${valor}
    Set Global Variable    ${valor}
    Inserir texto    ${PIX_BTN_VALOR_PIX}     ${valor}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_CONTINUAR_PARA_PAGADOR}
    Inserir texto    ${PIX_CAMPO_NOME_PAGADOR_QRCODE}    ${pix.nome_valido}
    ${cpf}=    FakerLibrary.CPF
    Inserir texto    ${PIX_CAMPO_CPF_CNPJ_QRCODE}    ${cpf}
    Clicar no botao    ${PIX_BTN_CONTINUAR_MINHAS_CHAVES}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA} 

E informo um valor para o QR code
    ${valor}=    Numerify    text=#,##
    ${valor}=    Set Variable    1${valor}
    Set Global Variable    ${valor}
    Inserir texto    ${PIX_BTN_VALOR_PIX}     ${valor}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_CONTINUAR_PARA_CHAVE}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_GERAR_QRCODE}

E clico no botão "Compartilhar"
    Swipe para encontrar elemento    50    80    50    1    500    ${RECARGA_BTN_COMPARTILHAR_COMPROVANTE_HOME}

E os botões "Cadastrar chave Pix" e "Deixar pra depois"
    Swipe para validar elemento    50    80    50    1    500     ${PIX_BTN_CADASTRAR_CHAVE_PIX}
    Swipe para validar elemento    50    80    50    1    500     ${PIX_BTN_DEIXAR_PARA_DEPOIS}

E clico no link "Editar" na tela de revisão
    Clicar no botao    ${PIX_BTN_EDITAR_CHAVE_PIX}

E consigo adicionar a chave novamente
    Run Keyword And Ignore Error    Cadastrar chave CPF    ${pix.chave_cpf}

E consigo adicionar o contato com chave novamente
    Run Keyword And Ignore Error    Cadastrar novo contato PIX    ${pix.chave_cpf}

E tento cadastrar a chave com senha invalida
    ${email}=          Free Email
    Inserir texto      ${PIX_INPUT_DESTIN}    ${email}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRO}
    Digitar a senha    @{caracteres_senha_errada}

E insiro o valor maior do que o valor disponível na conta corrente
    Clicar no botao    ${RECARGA_BTN_MOSTRAR_SALDO}
    Wait Until Element Is Visible    ${PIX_TXT_SALDO_CONTA_ZERO}
    Clicar no botao    ${PIX_BTN_VALOR_200}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_CONTINUAR_PARA_PAGADOR}
    Clicar no botao    ${PIX_BTN_CONTINUAR_MINHAS_CHAVES}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE_CPF}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_GERAR_QRCODE}

E tento cadastrar a chave sem inserir o código do e-mail
    ${email}=          Free Email
    Inserir texto      ${PIX_INPUT_DESTIN}    ${email}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRO}
    Digitar a senha    @{caracteres_senha}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

E tento cadastrar a chave sem inserir o código do SMS
    ${numero}=        Numerify    319%%%%%%%%
    Inserir texto      ${PIX_INPUT_DESTIN}    ${numero}
    Clicar no botao    ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRO}
    Digitar a senha    @{caracteres_senha}
    Clicar no botao    ${PIX_BTN_CONTINUAR}

E consigo validar as informações do pix copia e cola e compartilhar o comprovante
    Swipe para validar elemento      50    70    50    20    500    ${PIX_BTN_CHAVE_INFORMACOES_CONTATO}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_VER_COMPROVANTE_PIX}
    Swipe para validar elemento      50    70    50    20    500    ${RECARGA_BTN_COMPARTILHAR_COMPROVANTE_HOME}

E consigo limpar o valor clicando no icone X
    Clicar no botao    ${PIX_BTN_VALOR_PIX}
    Clicar no botao    ${PIX_BTN_LIMPAR_CAMPO_VALOR_PIX}
    Verificar se elemento está visível    ${PIX_CAMPO_VALOR_PIX_SEM_VALOR}

E valido que seja possivel criar uma nova chave celular
    Swipe para encontrar elemento    50    20    50    80    500    ${PIX_BTN_FECHAR_TELA_CHAVE_CRIADA}
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Verificar se elemento está visível    ${PIX_BTN_CHAVE_CELULAR_ATIVA}
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_CELULAR}
    Clicar no botao    ${RECARGA_VOLTAR_COMPROVANTE}

E valido que seja possivel criar uma nova chave email
    Swipe para encontrar elemento    50    20    50    80    500    ${PIX_BTN_FECHAR_TELA_CHAVE_CRIADA}
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Verificar se elemento está visível    ${PIX_BTN_CHAVE_EMAIL_ATIVA}
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_EMAIL}
    Clicar no botao    ${RECARGA_VOLTAR_COMPROVANTE}

E excluo a chave pix
    [Arguments]    ${chave_ativa}
    Clicar no botao    ${chave_ativa}
    Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE}
    Clicar no botao    ${PIX_BTN_SIM_QUERO_EXCLUIR}
    Digitar a senha    @{caracteres_senha}
    Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}

###ENTAO
Então realizo o agendamento do PIX com sucesso
    Clicar em Enviar Pix na tela de revisao final
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}
    Validar mensagem de pix agendado com sucesso

Então consigo cancelar o agendamento deste PIX
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_CANCELAR_AGENDAMENTO}
    Clicar no botao    ${PIX_BTN_CANCELAR_AGENDAMENTO_POPUP}
    Digitar a senha    @{caracteres_senha}
    Wait Until Page Contains    ${pix.mensagem.agendamento_cancelado}

Então o app retorna a lista da(s) instituição(ões) conforme a pesquisa realizada
    Page Should Contain Element    ${PIX_BTN_BANCO_BMG}

Então o app habilita o botão "Cadastrar chave"
    Swipe para validar elemento    50    80    50    20    500    ${PIX_BTN_CADASTRAR_CHAVE}
    Element Should Be Enabled    ${PIX_BTN_CADASTRAR_CHAVE}

Então não consigo realizar meu agendamento PIX
    Wait Until Page Contains    ${pix.mensagem.senha_invalida}

Então consigo visualizar o comprovante do meu PIX com os dados do agendamento
    Swipe para encontrar elemento    50    80    50    20    500    ${PIX_BTN_COMPROVANTE_TELA_SUCESSO}
    Wait Until Page Contains    ${pix.mensagem.dados_agendamento}

Então consigo visualizar o comprovante do meu PIX com os dados do agendamento pelo extrato
    Wait Until Page Contains    ${pix.mensagem.dados_transacao}
    Wait Until Page Contains    ${pix.mensagem.transacao_agendada_extrato}

Então não consigo cancelar o agendamento deste PIX
    Wait Until Page Contains    ${pix.mensagem.erro_ao_cancelar_agendamento}

Então vejo a lista de contatos cadastrados
    Wait Until Page Contains Element    ${PIX_BTN_CONTATO_CADASTRADO1}

Então o app apresenta o Extrato Pix com todas as transações realizadas
    Verificar se elemento está visível    ${PIX_TXT_PIX_CHAVE_EXTRATO}

Então consigo realizar um PIX com sucesso
    Inserir valor pix e continuar    ${pix.valor_pix_100}
    Clicar em Enviar Pix na tela de revisao final
    Validar mensagem de pix realizado com sucesso

Então o app apresenta as 3 telas esperadas
    Wait Until Page Contains    ${pix.mensagem.ajuda_valor_pix1}
    Clicar no botao    ${PIX_BTN_PROXIMO_TELA_AJUDA}
    Wait Until Page Contains    ${pix.mensagem.ajuda_valor_pix2}
    Clicar no botao    ${PIX_BTN_PROXIMO_TELA_AJUDA}
    Wait Until Page Contains    ${pix.mensagem.ajuda_valor_pix3}

Então o app habilita o botão “Continuar para revisão”
    Swipe para validar elemento    50    60    50    10    500    ${PIX_BTN_CONTINUAR_REVISAO}
    Element Should Be Enabled    ${PIX_BTN_CONTINUAR_REVISAO}

Então o app exibe a mensagem "Número inválido"
    Verificar se o texto está visível    ${pix.mensagem.numero_invalido}

Então o app apresenta as opções de "Agência e Conta" e "Chave Pix"
    Verificar se elemento está visível    ${PIX_BTN_CONTATO_AGENCIA_CONTA}
    Verificar se elemento está visível    ${PIX_BTN_CONTATO_CHAVE_PIX}

Então realizo o PIX com sucesso
    Validar mensagem de pix realizado com sucesso

Então o app apresenta os menus: Enviar Pix, Receber Pix, Pagar com QR Code, Pix Saque e Pix Troco, Pix Copia e Cola, Meus contatos Pix, Meus limites Pix
    Verificar se elemento está visível    ${PIX_BTN_ENVIAR_PIX}
    Verificar se elemento está visível    ${PIX_BTN_RECEBER_PIX}
    Verificar se elemento está visível    ${PIX_BTN_PAGAR_QRCODE}
    Swipe para validar elemento por coordenadas    320    400    70    400    500    ${PIX_BTN_SAQUE_TROCO}
    Swipe para validar elemento por coordenadas    320    400    70    400    500    ${PIX_BTN_COPIA_COLA}
    Swipe para validar elemento por coordenadas    320    400    70    400    500    ${PIX_BTN_MEUS_CONTATOS}
    Swipe para validar elemento por coordenadas    320    400    70    400    500    ${PIX_BTN_MEUS_LIMITES}

Então visualizo a tela de pagamento pix realizado com sucesso
    Validar mensagem de pix realizado com sucesso

Então devo visualizar a tela de informar o código do pix a ser pago
    Inserir texto      ${PIX_CAMPO_COPIA_COLA}    ${pix.copia_cola_com_valor}
    Clicar no botao    ${PIX_BTN_CONTINUAR}
    Wait Until Page Contains    ${pix.mensagem.voce_leu_qrcode}

Então visualizo a tela anterior onde deve ser possível informar novamente um código de QR Code
    Verificar se elemento está visível    ${pix.mensagem.titulo_tela_copia_e_cola}

Então o app lista o contato encontrado conforme a pesquisa realizada
    Verificar se elemento está visível    ${PIX_CONTATO_CARLOS}

Então o app abre a câmera para a decodificação do qr code
    Aceitar alertas se visivel na tela    Allow    Permitir    OK    Ok
    Verificar se elemento está visível    ${PIX_CAMERA_QRCODE}

Então o app apresenta a modal "Contato será excluído"
    Aceitar permissao da camera
    Wait Until Page Contains    ${pix.mensagem.contato_sera_excluido}

 Então o app apresenta a tela Minhas chaves vazia
    Wait Until Element Is Visible      ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Page Should Not Contain Element    ${PIX_BTN_LABEL_MINHAS_CHAVES}
    
Então o app apresenta a chave vinculada ao contato selecionado
    Verificar se elemento está visível    ${PIX_BTN_CHAVE_INFORMACOES_CONTATO}

Então sou direcionado ao fluxo de Cadastro de chave na tela "Tipo Chave"
    Verificar se elemento está visível    ${PIX_MODAL_TIPO_DE_CHAVE}

Então o app apresenta as mensagens “Não foi encontrada nenhuma chave Pix” e “Verifique se os dados estão corretos e tente novamente”
    Wait Until Page Contains    ${pix.mensagem.chave_pix_nao_encontrada}
    Wait Until Page Contains    ${pix.mensagem.verifique_dados}

Então o app apresenta a modal "O Token digitado não é válido"
    Wait Until Page Contains    ${pix.mensagem.token_digitado_invalido}

Então o app deve fechar a exibição do walkthrough
    Verificar se elemento está visível    ${PIX_BTN_AJUDA_VALOR_PIX}
    Page Should Not Contain Element       ${PIX_BTN_AJUDA_PULAR}

Então o app realiza a validação e exibe a mensagem "Email inválido."
    Wait Until Page Contains    ${pix.mensagem.email_invalido}

Então o app apresenta o toggle Agendar pagamento desabilitado por default
    Swipe para validar elemento    50    70    50    20    500    ${PIX_TOGGLE_OFF}
    Verificar se elemento está visível    ${PIX_TOGGLE_OFF}

Então o app apresenta o toggle "Salvar chave Pix nos contatos" habilitado por default
    Swipe para validar elemento    50    70    50    20    500    ${PIX_TOGGLE_ON}
    Verificar se elemento está visível    ${PIX_TOGGLE_ON}

Então o app não realiza a exclusão da chave selecionada
    Wait Until Page Contains    ${pix.mensagem.nao_excluir_contato}

Então o app apresenta a tela do fluxo de ativação de token
    Verificar se elemento está visível    ${LOGIN_BTN_VAMOS_COMECAR}

Então o app apresenta a tela Revisão
    Verificar se elemento está visível    ${PIX_TITULO_TELA_REVISAO}

Então o app habilita o botão “Fazer Pix para este E-mail”
    Swipe para validar elemento    50    50    50    1    500    ${PIX_BTN_FAZER_PIX_EMAIL}

Então o app não apresenta o toggle "Salvar chave Pix nos contatos" por default
    Page Should Not Contain Element    ${PIX_TOGGLE_ON}
    Page Should Not Contain Element    ${PIX_TOGGLE_OFF}

Então sou direcionado para tela de "Revisão"
    Verificar se elemento está visível    ${PIX_TITULO_TELA_REVISAO}

Então a chave aleatoria é removida da listagem
    Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
    Wait Until Page Contains    ${pix.mensagem.nao_podera_usar_chave}
    Clicar no botao    ${PIX_BTN_OK_ENTENDI}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Page Should Not Contain Element    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}
    Run keyword and Ignore Error     Cadastrar chave do usuario    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}

Então o app verifica que o tipo da chave se transformou em CNPJ, conforme a quantidade de dígitos inseridos
    Verificar se elemento está visível    ${PIX_BTN_FAZER_PIX_CNPJ}

Então consigo ver o card "Chave solicitada para cadastro" com as devidas informações
    Do Swipe By Percent     50    80    50    20    500
    Wait Until Page Contains    ${pix.mensagem.cliente_nathan_martins}
    Wait Until Page Contains    ${pix.mensagem.cpf_nathan_martins}
    Wait Until Page Contains    ${pix.mensagem.banco_nathan_martins}
    Wait Until Page Contains    ${pix.mensagem.agencia_conta_nathan_martins}
    Run Keyword And Ignore Error    Apagar chave apos criacao    ${PIX_BTN_CHAVE_ALEATORIA_ATIVA}

Então o app apresenta a modal com o título "Sua conta está bloqueada para realizar transações"
    Wait Until Page Contains    ${pix.mensagem.conta_bloqueada}

Então o app habilita o botão “Fazer Pix para este CNPJ”
    Verificar se elemento está visível    ${PIX_BTN_FAZER_PIX_CNPJ}

Então app permite que o usuário selecione se o número é uma chave CPF ou Celular
    Verificar se elemento está visível    ${PIX_BTN_ESSA_E_CHAVE_CPF} 
    Verificar se elemento está visível    ${PIX_BTN_ESSA_E_CHAVE_CELULAR}

Então o app apresenta o card com as informações: Nome e chave do cliente, nome e dados do banco do cliente, valor da transação, Descrição
    Validar mensagem de pix realizado com sucesso
    Swipe para validar elemento           50    70    50    20    500    ${PIX_BTN_CONTATO_CHAVE_PIX}
    Swipe para validar elemento           50    70    50    20    500    ${PIX_BTN_LABEL_BANCO_BMG}
    Swipe para validar elemento           50    70    50    20    500    ${PIX_BTN_LABEL_VALOR}
    Swipe para validar elemento           50    70    50    20    500    ${PIX_BTN_LABEL_DESCRICAO}
    Swipe para validar o texto na tela    50    70    50    20    500    ${pix.mensagem.texto_descricao}

Então sou redirecionado para a lista de contatos
    Verificar se elemento está visível    ${PIX_TXT_SEUS_CONTATOS}

Então sistema disponibiliza as opções de compartilhamento
    Verificar se elemento está visível    ${DUDA_BTN_COMPARTILHAR_AIRDROP}

Então o app apresenta a tela com o título "Seu Pix foi agendado com sucesso!"
    Validar mensagem de pix agendado com sucesso

Então o app não apresenta as chaves Aleatória e CPF como uma opção de cadastro
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_EMAIL}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_CHAVE_CELULAR}
    Page Should Not Contain Element    ${PIX_BTN_CADASTRAR_CHAVE_CPF}
    Page Should Not Contain Element    ${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}

Então o app apresenta o registro de débito do pix
    ${extrato_pix}=    Set Variable    //XCUIElementTypeStaticText[contains(@name,"${valor_pix}")]
    Swipe para validar elemento    50    70    50    20    500    ${extrato_pix}

Então o app apresenta em qual banco se encontra a chave
    Verificar se elemento está visível    ${PIX_TXT_BANCO_CONTATO}

Então o app oculta o valor e apresenta a label Toque para mostrar
    Verificar se elemento está visível    ${RECARGA_BTN_MOSTRAR_SALDO}

Então o app redireciona a tela “Minhas chaves”
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}

Então o app apresenta o card com o subtítulo “Cadastre e gerencie suas chaves Pix”
    Swipe para validar o texto na tela    50    70    50    20    500    ${pix.mensagem.cadastre_gerencie_chaves}

Então o app apresenta a mensagem “Não existem lançamentos”
    Wait Until Page Contains    ${pix.mensagem.nao_existem_lancamentos}

Então o app apresenta o card “Última transação” sem nenhum dado a ser exibido
    Swipe para validar o texto na tela    50    70    50    20    500    ${pix.mensagem.ultima_transacao_nenhuma}

Então o app apresenta a tela Escolha qual tipo de chave você quer criar"
    Wait Until Page Contains    ${pix.mensagem.escolha_tipo_chave}

Então o app apresenta o registro de crédito do pix
    Clicar no botao    ${HOME_BTN_VER_EXTRATO}
    ${extrato_pix}=    Set Variable    //XCUIElementTypeStaticText[contains(@name,"${valor_pix}")]
    Swipe para validar elemento    50    70    50    20    500    ${extrato_pix}

Então o app não permite que seja feito o pagamento outra vez
    Verificar se elemento está visível    ${PIX_POPUP_ERRO}

Então o app não apresenta o botão "Cadastrar nova chave"
    Verificar se elemento não está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}   

Então o app habilita o botão “Fazer Pix para este Celular”
    Element Should Be Enabled    ${PIX_BTN_FAZER_PIX_NUMERO}   

Então o app deve habilitar o botão “Fazer Pix para esta chave aleatória”.
    Element Should Be Enabled    ${PIX_BTN_FAZER_PIX_CHAVE_ALEATORIA}

Então o app apresenta a data e valor da última transação realizada
    Verificar se elemento está visível    ${PIX_TXT_HOJE_ULTIMA_TRANSACAO}  
    Verificar se elemento está visível    //XCUIElementTypeStaticText[contains(@name,"${valor_pix}")]

Então gero um QR Code dinâmico com sucesso e consigo copiar o código
    Wait Until Page Contains    ${pix.mensagem.qrcode_gerado_sucesso}
    Swipe para encontrar elemento    50    70    50    20    500    ${PIX_BTN_COPIAR_CODIGO}
    Wait Until Page Contains    ${pix.mensagem.qrcode_copiado}

Então gero um QR Code com sucesso
    Verificar se elemento está visível        ${PIX_TXT_QR_GERADO_COM_SUCESSO} 
Então gero um QR Code dinâmico com sucesso e consigo compartilhar o código
    Wait Until Page Contains    ${pix.mensagem.qrcode_gerado_sucesso}
    Swipe para encontrar elemento    50    70    50    20    500    ${RECARGA_BTN_COMPARTILHAR_COMPROVANTE_HOME}
    Então sistema disponibiliza as opções de compartilhamento

Então deverá apresentar a data do agendamento na tela de revisão
    Verificar se elemento está visível    ${PIX_TITULO_TELA_REVISAO}
    Wait Until Page Contains    ${data_agendamento}

Então o app apresenta a tela "Cadastre sua chave Pix"
    Verificar se elemento está visível    ${PIX_TXT_CADASTRE_SUA_CHAVE}

Então sou redirecionado à tela "Minhas chaves"
    Verificar se elemento está visível    ${PIX_TXT_MINHAS_CHAVES}

Entao botao continuar fica desabilitado
    Element Should Be Disabled    ${PIX_BTN_CONTINUAR_PARA_PAGADOR}
Então o app apresenta os dados “Nome do cliente”, "Chave cadastrada" e "Compartilhar chave"
    Wait Until Page Contains    ${pix.nome_cliente}
    Wait Until Page Contains Element    ${PIX_HOME_INFORMACOES_CHAVE_ALEATORIA}
    Wait Until Page Contains Element    ${PIX_BTN_HOME_COMPARTILHAR_CHAVE}

Então não consigo selecionar uma data menor do que a atual
    ${data_anterior}=     Get Current Date    result_format=%d/%m/%Y   increment=-1 day
    ${dia_mes}=           Get Current Date    result_format=%-d        increment=-1 day
    ${dia_anterior}=      Set Variable    xpath=(//XCUIElementTypeStaticText[@name="${dia_mes}"])[1]
    Clicar no botao    ${dia_anterior}
    Clicar no botao    ${PIX_BTN_SELECIONAR_ESSA_DATA}
    Verificar se elemento está visível    ${PIX_BTN_CALENDARIO_AGENDAMENTO}
    Page Should Not Contain Text    ${data_anterior}

Então o app realiza a soma entre os valores selecionados mostrando o resultado com a formatação R$ X,XX
    Validar valor do campo "Valor PIX" da tela Valor do Pix    560,00

Então o app habilita a câmera para a leitura do qr code
    Aceitar alertas se visivel na tela    Allow    Permitir    OK    Ok
    Verificar se elemento está visível    ${PIX_CAMERA_QRCODE}

Então verifico o valor do QR Code no formato de um link branco e não consigo alterar o valor
    Wait Until Element Is Visible    ${PIX_VALOR_QRCODE_FIXO}
    Click Element                    ${PIX_VALOR_QRCODE_FIXO}
    Element Should Be Visible        ${PIX_VALOR_QRCODE_FIXO}

Então não consigo selecionar uma data maior que 120 dias a partir da data atual
    ${dia}    Get Current Date    result_format=%-d   increment=122 days
    ${dia}    Set Variable    xpath=(//XCUIElementTypeStaticText[@name="${dia}"])[1]
    Swipe calerendário agendamento    5
    Clicar no botao    ${dia}
    Clicar no botao    ${PIX_BTN_SELECIONAR_ESSA_DATA}
    ${data_agend_final}    Get Element Attribute    ${PIX_TXT_DATA_AGENDAMENTO}    value
    Should Be Equal    ${data_agend_inicial}    ${data_agend_final}

Então o app apresenta os valores conforme configurado em Meus Limites Pix
    Verificar se elemento está visível    ${PIX_VALORES_MIN_MAX}

Então a chave é removida
    Page Should Not Contain Element    ${PIX_TXT_CHAVE_COM_MASCARA_MARIA}

Então o contato é excluido
    Wait Until Page Contains Element    ${PIX_BTN_CADASTRAR_CONTATO}
    Sleep    5s
    Page Should Not Contain Element     ${PIX_BTN_CONTATO_MARIA}

Então o app deve apresentar a mensagem dizendo não ser possível fazer pix para a mesma conta
    Verificar se elemento está visível    ${PIX_NAO_FOI_POSSIVEL_CONTINUAR}

Então o app apresenta a tela "Solicitação de Chave Pix enviada com sucesso!"
    Verificar se elemento está visível    ${PIX_TXT_CHAVE_CRIADA}
    Run Keyword And Ignore Error    Apagar chave apos criacao    ${PIX_BTN_CHAVE_CPF_ATIVA}

Então a chave CPF é removida da listagem
    Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}
    Wait Until Page Contains    ${pix.mensagem.nao_podera_usar_chave}
    Clicar no botao    ${PIX_BTN_OK_ENTENDI}
    Verificar se elemento está visível    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Page Should Not Contain Element    ${PIX_BTN_CHAVE_CPF_ATIVA}
    Run keyword and Ignore Error     Quando cadastro uma chave CPF

Então visualizo a mensagem "Senha inválida. Tente novamente."
    Wait Until Element Is Visible    ${PIX_TXT_SENHA_INVALIDA}

Então visualizo a mensagem "Campo obrigatório"
    Wait Until Element Is Visible    ${PIX_TXT_CAMPO_OBRIGATORIO}

Então visualizo a mensagem "Solicitação de Chave Pix enviada com sucesso!"
    Verificar se elemento está visível    ${PIX_TXT_CHAVE_CRIADA}
  
![BANCO BMG](https://www.bancobmg.com.br/lumis-theme/br/com/bmg/portal/theme/bmg-portal/img/logo.svg)

Projeto de automação de testes, utilizando Robot Framework - [Appium Library](https://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)

##  Estrutura do projeto <br/>

automacao-meu-bmg/api - é onde colocamos algumas integrações com APIs para alguns cenários.

automacao-meu-bmg/scripts_mobile - Onde deixamos alguns scripts fora do contexto do projeto principal, mas que envolvem automação mobile.

O projeto é dividido pelas plataformas iOS e Android:

automacao-meu-bmg/ios - para a plataforma iOS 
automacao-meu-bmg/android - para a plataforma Android

Ambos compartilham a mesma estrutura:

plataforma/resources
*   utils: Pasta onde armazenamos alguns arquivos com scripts de utilidade para o projeto.
*   devices.dat:  Arquivo contendo os dispositivos e versões para execução via Browserstack
*   base.robot: Arquivo onde declaramos as librarys,resources e variables  utilizadas no projeto.
*   config.robot: Arquivo onde temos o Test Setup e o Test Teardown 
*   hooks.robot: Arquivo destinado a inserção  de keywords que serão utilizadas em todo o projeto .
*   **variables.robot**: Esse arquivo cada um terá que criar o seu com esse exato nome. Esse arquivo irá conter as variáveis individuais de cada um. Por exemplo, as capabilities do appium que são individuais, como deviceName, platformVersion, UDID, etc. Existem algumas variáveis que são importantes ter nesse arquivo:
  1. ${PLATFORM} - A mais importante. Essa variável deve conter apenas o valor "local", para executar os testes localmente, ou "bs" para executar os testes na Browserstack.
  2. ${LOCAL_URL} - A URL local do appium, ex: http://0.0.0.0:4723 para appium 2.0 ou http://0.0.0.0:4723/wb/hub para versões anteriores.
  3. ${PLATFORM_VERSION} - Versão do seu iOS.
  4. ${UDID} - ID do seu dispositivo.
  5. ${DEVICE_NAME} - Nome do seu dispositivo.
  6. ${USERNAME_BS} - Seu usuário de acesso da Browserstack
  7. ${ACCESS_KEY_BS} - Sua chave de acesso da Browserstack

  * Exemplo de arquivo variables.robot
  ```
  *** Variables ***
  ${PLATFORM}                           local        ###DETERMINA EM QUAL AMBIENTE RODAR OS TESTES (local, bs)
  ${LOCAL_URL}                          http://0.0.0.0:4723
  ${PLATFORM_VERSION}                   17.4
  ${UDID}                               seu_udid
  ${DEVICE_NAME}                        iPhone
  ${USERNAME_BS}                        usuariobs
  ${ACCESS_KEY_BS}                      chavebs
  ```

plataforma/resources/test_data
*   dev.yaml: Arquivo destinado para alocarmos as massas para o ambiente de DEV
*   qa.yaml: Arquivo destinado para alocarmos as massas para o ambiente de QA

plataforma/features
* Pasta onde será centralizado os arquivos de testes

plataforma/pages
* Pasta onde será centralizado os elementos e Keywords de actions

plataforma/steps
* Pasta onde será centralizado as Keywords de steps que serão utilizadas nos arquivos de testes (Features)

plataforma/apps
* Pasta onde fica os apps do projeto.

<br/>

## Configurando seu ambiente <br/>

Pré-requisitos<br/>  
1 .  Ser admin local da sua máquina <br/>
 2.   Possuir o git instalado, [veja aqui](https://git-scm.com/book/pt-br/v2/Come%C3%A7ando-Instalando-o-Git) como instalar <br/> 

 *   Primeiro passo será configurar gerar uma chave SSH e configurar em seu ambiente. <br/>

Caso queira aprofundar mais, poderar olhar o guia do próprio GitLab de como gerar uma [SSH](https://gitlab.bancobmg.com.br/help/ssh/README#generate-an-ssh-key-pair)<br/>

  1. Abra o terminal 
  2. Rode o comando abaixo (coloque seu e-mail)<br/>

                  ssh-keygen -t rsa -b 4096 -C "seu_email@bancobmg.com.br"

  3. Salve sua chave no local indicado, caso prefira salvar em outro local lembre-se da onde salvou

  4. Vamos abrir a chave que acabamos de criar com o seguinte comando, se você trocou o local que salvou sua chave, deve incluir o caminho correto após o "-f"

                                      ssh-keygen -o -f ~/.ssh/id_rsa
  5.  Adicionado a chave SSH no GitLab

      5.1 Visualizar o valor com o seguinte comando:<br/>



                                type C:\Users\%USERNAME%\.ssh\id_rsa.pub

                                            # Powershell
                                cat C:\Users\$env.Username\.ssh\id_rsa.pub

                                              # Git Bash  
                                cat /c/Users/$USERNAME/.ssh/id_rsa.pub


  6. Copie o valor exibido<br />
    
  7. Adicione a sua conta<br/>
      
      No seu navegador, logado em sua conta, clique no seu avatar > settings (ou configurações) > SSH Keys 
    (encontra-se no menu à esquerda.)<br/>
      Na tela que se abre, você vai colar toda a chave no campo Key. Cuidado para não incluir nenhum caracter 
      (inclusive espaços) antes ou depois da chave, isso irá invalidá-la.<br/>
      Caso queira, voce pode definir uma data de expiração para sua chave, quando chegar tal data, precisará 
      incluir uma chave nova.<br/> 

  8. Verificando se tudo funciona corretamente <br />

      Para saber de sua chave foi adicionada com sucesso, abra seu terminal e digite o seguinte comando (não esqueça de trocar "seu_email"):


                                    ssh -T seu_email@bancobmg.com.br
                                                  ou
                                    ssh -T git@gitlab.bancobmg.com.br


A primeira vez que estiver conectando ao GitLab via SSH, você vai ser perguntado para verificar a autenticidade do host do GitLab que você está se conectando, sendo assim responda yes e pressione Enter.

Se tudo correu bem você verá uma mensagem de: Welcome to GitLab, @username!         

## Clonando o projeto e instalando o Robot Framework<br />

*  Baixe e instale o Node.js. Você pode baixar a versão mais recente do Node.js [aqui.](https://nodejs.org/pt-br/download)

*  Baixe e instale a ultima versão do Python [aqui.](https://www.python.org/downloads/)

      
      Durante a instação se o seu sistema operacional for Windows, já marque a opção de inserir a variável no PATH <br/>  Caso seja MACOS inserir a variável de ambiente para seu python 
      
*   Clone o projeto para o diretório desejado 

                  git clone git@gitlab.bancobmg.com.br:digital/qa/automacao-meu-bmg.git

*   Instale o VSCode download [aqui](https://code.visualstudio.com/download)

                Adicione a extensão do Robot Framework Language Server ao seu VSCode

   *   Com o VSCode aberto, localize a pasta do projeto que você clonou, abra um terminal e execute o seguinte comando 


                                    MACOS    pip3 install -r requirements.txt

## Instalando e configurando o Appium <br />

* Appium server 

  Instale o Appium Server com o seguinte comando: <br/> 
    
    > sudo npm install -g appium
  
  Confira se foi instalado com sucesso com o comando:

    > appium -v
  
  Deve retornar a versão do Appium começando com 2. Caso contrário, repita o comando de intalação e troque "appium" por "appium@next".

  Instale o driver XCUITest <br/>
    > sudo appium driver install xcuitest
  
  Verifique a instalação do driver com o comando:
    > appium driver list
  
  Deve retornar uma lista dos drivers mostrando o xcuitest instalado em verde.

* Iniciando o appium:

  1. Abrir o programa **terminal**   <br />
  2. Digite **appium** <br/>

* Appium Inspector 

  Baixe e instale a última versão do Appium Inspector [aqui](https://github.com/appium/appium-inspector/releases)

  Configure o Appium Inspector de acordo com o seu dispositivo. Exemplo de JSON:

  ```
  {
    "platformName": "iOS",
    "appium:platformVersion": "17.4",
    "appium:xcodeOrgId": "XFBD65PL86",
    "appium:udid": "00008110-001955A92638401E",
    "appium:bundleId": "br.com.bancobmg.banco-digital-bmg.qa",
    "appium:automationName": "XCUITest",
    "appium:xcodeSigingId": "iPhone Developer"
  }
   ```

  Altere o "udid" e o "platformVersion" pra ficarem de acordo com o seu dispositivo. Não se esqueça de clicar no ícone "Save" dentro da caixa de texto para salvar e aplicar seu JSON.

  Para conseguir o "udid" e o "platformVersion" do seu iPhone, conecte seu dispositivo no Mac e siga os passos:
  1.  Abra o Xcode
  2.  Clique em "Window" no topo da tela
  3.  Selecione "Devices and Simulators"
  4.  Na aba "Devices" selecione seu dispositivo
  5.  Seu "udid" está no campo "Identifier" e o "platformVersion" é a versão do seu iOS descrita na primeira linha.

  Você também pode salvar essa configuração como um preset clicando no botão "Save As" ao lado de "Start Session"

  
### Configurando o iPhone e instalando o app

  **Para conseguir o aplicativo você deverá entrar em contato com o time responsável pela publicação do app na Firebase e passar um email @gmail para incluirem você ao grupo. Depois disso, acesse o Firebase com o email que você passou e baixe o app "QA", versão "hmlautomacao".**

  Com app instalado, siga os passos abaixo:

  Habilite o modo desenvolvedor do seu iPhone:
    1.  Abra os Ajustes
    2.  Selecione Privacidade e Segurança
    3.  Selecione Modo de Desenvolvimento
    4.  Ative o Modo de Desenvolvimento
  
  Ative a opção de "Confiar" no app:
    1.  Abra os Ajustes
    2.  Selecione Geral
    3.  Selecione Gestão de VPN e dispositivo
    4.  Selecione Banco BMG S/A.
    5.  Clique em Confiar
<br/>


### Configurando o WebDriver Agent 

**Antes desses passos, você precisa estar incluso no grupo de desenvolvedor da Apple Developer. Procure o time responsável e diga que você precisa ser incluso no grupo de nome "Banco BMG S/A." com ID de equipe "XFBD65PL86" pra conseguir configurar o xcode pra automação.**

* Instale o carthage
  > sudo npm install -g carthage <br/>

* Instale o xcode correspondente com a versão do seu Mac e do seu iOS. Veja em qual versão está o seu Mac e seu dispositivo iOS e baixe uma versão que seja compatível aqui: https://xcodereleases.com/ <br/><br/>

  Após instalar, abra o Xcode para garantir que tudo esteja ok. Caso apareça uma tela perguntando para quais plataformas você deseja desenvolver, selecione MacOS e iOS.

   O Xcode é um software de desenvolvimento e gerenciamento de projetos da Apple. A gente vai usar ele pra configurar o WebDriverAgent no seu iPhone através do projeto incluso com o driver do appium, "xcuitest".

* Abra o projeto do WebDriver Agent.

  O projeto deverá estar no caminho onde foi instalado o driver xcuitest do appium. Abra uma janela do Finder, use o atalho "Shift + Command + G", digite /User/seu.usuario/ e dê um duplo clique nesta opção. Exemplo:
    > /Users/thiago.campos/

  Após abrir o diretório, use o atalho “Command + Shift + . “ para exibir os arquivos ocultos. Você deve conseguir ver uma pasta com o nome “.appium”. Caso contrário, você fez a instalação do appium em outro local. Procure onde foi instalado e abra a pasta .appium.

  Na sequência, siga o diretório
  
  > node_modules/appium-xcuitest-driver/node_modules/appium-webdriveragent/  <br/>

  E abra o arquivo WebDriverAgent.xcodeproj com o Xcode

  Em algumas ocasiões, o Xcode pode não ter permissão para modificar o arquivo. Nesse caso, siga as instruções abaixo:
    1.  Clique com o botão direito na pasta "appium-webdriveragent", que é onde está localizado o arquivo "WebDriverAgent.xcodeproj" do passo anterior.
    2.  Selecione "Obter Informações"
    3.  Clique em "Compartilhamento e Permissões"
    4.  Clique no cadeado no canto inferior direito para desbloquear as opções
    5.  Na aba "Privilégio", mude todas as opções para "Leitura e Gravação"
    6.  Logo abaixo, clique no circulo 3 pontinhos e uma setinha para baixo e selecione "Aplicar aos itens incluídos"
    7.  Clique novamente no cadeado para trancar, feche o projeto e abra novamente o "WebDriverAgent.xcodeproj"

  Em seguida, configure o projeto:

   1. Clique em "WebDriverAgent" na primeira coluna da esquerda
   2. Clique em "WebDriverAgentLib" na segunda coluna da esquerda abaixo de "Targets" (**Existem opções com nomes parecidos nessa coluna. Garanta que esteja selecionando a correta. Caso necessário, expanda a coluna para ver o nome completo dos itens**)
      Selecione a aba "Signing & Capabilities"
      Marque a caixa "Automatically manage signing"
      No dropdown "Team", selecione o time do Banco BMG no qual você foi incluso. Se não aparecer essa opção você ainda não foi incluso ou você não está logado na conta que foi inclusa. Certifique-se de estar logado com a conta correta.
      No campo de texto "Bundle Identifier" coloque um Bundle **único**. Ex: com.bmg.seu.usuario.automacao (Esse bundle é usado apenas nesse passo e não é relacionado com o BundleId do aplicativo)
   3. Clique em "WebDriverAgentRunner" na segunda coluna da esquerda
      Selecione a aba "Signing & Capabilities"
      Marque a caixa "Automatically manage signing"
      No dropdown "Team", selecione o mesmo time do passo 2.
      No campo de texto "Bundle Identifier" coloque o mesmo Bundle do passo 2.
      As configurações devem estar [assim.](https://bancobmg-my.sharepoint.com/:i:/g/personal/breno_freitas_bancobmg_com_br/EZ5z-KvRH55BsKAPqxRxa24BaN9mi_aQuHnIUyzeEbOgvg?e=0NmUyR)
    4. Conecte seu iPhone via cabo no Mac
    5. No topo da janela do Xcode, acima da aba "Signing & Capabilities", clique no campo onde contém o nome do seu iPhone ou de outro dispositivo e tenha certeza de selecionar o seu dispositivo físico que está conectado, que deve estar abaixo de iOS Device na lista que irá abrir. (Desconete a VPN se estiver com problema pra reconhecer seu dispositivo).
    6. Logo a esquerda de onde você clicou pra escolher o dispositivo, clique para abrir uma lista e selecione "WebDriverAgentRunner".
    7. Com o Xcode aberto e em primeiro plano, no topo da tela, clique na aba "Product" e selecione a opção "Test" e aguarde a build finalizar.

  Se tudo deu certo até aqui, seu WebDriverAgent estará configurado.

<br/>

* **Caso não funcione**, você pode tentar de outra maneira:
  Vá para o diretório onde você descompactou o WebDriverAgent via terminal <br/>
  **Dica: arraste a pasta para o terminal e acrescentar um cd no inicio** 
  Estando no diretório execute o seguinte comando 
  >xcodebuild -project WebDriverAgent.xcodeproj -scheme WebDriverAgentRunner -destination 'id=SEUUDID' test<br/>

  Abra o arquivo WebDriverAgent.xcodeproj <br/>
    1. Clique em WebDriver Agent 
    2. Clicar no WebDriver Agent Runner
    3. Clicar na aba Singing & Capabilities 
  
  As configurações devem estar [assim.](https://bancobmg-my.sharepoint.com/:i:/g/personal/breno_freitas_bancobmg_com_br/EZ5z-KvRH55BsKAPqxRxa24BaN9mi_aQuHnIUyzeEbOgvg?e=0NmUyR)
  
  Seu simulador vai exibir o seguinte [icone](https://bancobmg-my.sharepoint.com/:i:/g/personal/breno_freitas_bancobmg_com_br/Eb9xa41jyABNoZ9LMl4TIDQBL47o-zuOvZtZci2lR1n2bg?e=4V65s2)


### Configurar Simulador <br/>

  **Faça essa parte apenas se você precisar de um simulador**

* Com o Xcode aberto, clique em Window > Devices and Simulators (caso apareça uma opção para download dos simuladores, pode aceitar).

    1. Clique sobre a versão do iOS que você deseja emular, e copie o número do Identifier (UDID) que será utilizado na automação.
    2. Feche a janela dos simuladores.
    2. No canto superior da tela na parte central, clique em WebDriverAgentRunner e selecione a versão do simulador de sua escolha e clique no botão de “play” logo ao lado esquerdo para buildar o projeto. A primeira execução pode demorar alguns minutos.
    3. Após o build Clique em Product > Test para abrir o simulador.
    4. Com o simulador aberto, basta arrastar o arquivo .APP do aplicativo Meu BMG para a tela do simulador e aguardar a instalação.

### Executar a automação <br/>

  1. Com tudo configurado e com o dispositivo conectado, abra o appium (abra um terminal e digite appium).
  2. Abra o Appium Inspector, selecione o JSON que você criou nos passos anteriores com a configuração do seu dispositivo e clique em "Start Session".
  3. Aguarde o inicio da sessão. Se a sessão iniciou com sucesso, tudo está funcionando come devia e você pode fechar o Appium Inspector. Se houve algum problema, procure ajuda para tentar resolver.
  4. Abra a pasta do projeto com o VScode e mude para o diretório do ios:
      > cd ios
  5. Execute um teste. Exemplo:
     > robot -i ct-001 -d results/test_login features/login.robot

    `robot` = comando do Robot Framework para execução
    `-d results/test_login` = diretório com o resultado dos testes (log, output e report). 
    `-i ct-001` = executa um CT referenciado com a TAG *ct-001*
    `features/login.robot` = caminho do arquivo a ser executado


### Possíveis problemas    <br />

Se no momento de executar o script de teste ocorrer o seguinte erro: <br />
> ValueError: Timeout value connect was <object object at 0x00000201B5F34B80>, but it must be an int, float or None.

Siga o passo-a-passo abaixo: <br />
1. Execute o comando **python.exe -m pip install --upgrade pip** para atualizar a versão do pip;
2. Execute o comando **pip install urllib3==1.26.16**;
3. E por fim execute o script de teste para validar a correção;


Se no momento de executar o script de teste ocorrer o seguinte erro: <br />
> No module named 'pkg_resources' Traceback (most recent call last): 

1. Execute o comando pip install setuptools 
2. E execute novamente o script de teste para validar a correção; 



## Documentação    <br />

[Readme RobotFramework Appium](https://github.com/serhatbolsu/robotframework-appiumlibrary#readme)

 [Appium Library](http://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)

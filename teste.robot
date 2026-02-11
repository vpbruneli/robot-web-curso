*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${SITE_URL}  https://automationpratice.com.br/ 
${SITE_URL_VINICIUS}  https://google.com.br/ 
${USER_EMAIL}  qazando@gmail.com
${USER_SENHA}  123456

*** Keywords ***
Abrir Site Vinicius
    Open Browser  ${SITE_URL_VINICIUS}    chrome

Abrir Site
    Open Browser  ${SITE_URL}    chrome

Abrir esse site
    [Arguments]  ${url}
    Open Browser  ${url}    chrome

Aguardar site carregar
    Sleep  time_=3s

Clicar sobre o botao login
    Click Element  xpath://a[@href='/login']

Digitar email
    Input Text  id:user  ${USER_EMAIL}

Digitar senha
    Input Text  id:password  ${USER_SENHA}

Clicar em logar
    Click Element  id:btnLogin

Verificar texto login realizado
    ${texto_atual}  Get Text  id:swal2-title
    Should Be Equal As Strings  ${texto_atual}  Login realizado

Tirar Print
    Capture Page Screenshot
    

*** Test Cases ***
Cenário 1: Acessando o site do Robot
    [Tags]  Teste1
    Abrir Site
    Aguardar site carregar
    Clicar sobre o botao login
    Aguardar site carregar
    Digitar email
    Digitar senha
    Clicar em logar
    Aguardar site carregar
    Capture Page Screenshot
    Verificar texto login realizado
    Close Browser

Cenário 2: Testando Robot
    Abrir Site Vinicius
    Aguardar site carregar
    Clicar sobre o botao login
    Aguardar site carregar
    Digitar email
    Digitar senha
    Clicar em logar
    Aguardar site carregar
    Close Browser

Cenário 3: Testando valor no teste
    [Tags]  Teste3
    Abrir esse site  https://google.com.br/ 
    Aguardar site carregar
    Clicar sobre o botao login
    Aguardar site carregar
    Digitar email
    Digitar senha
    Clicar em logar
    Aguardar site carregar
    Close Browser
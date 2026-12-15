
*** Settings ***
Library     SeleniumLibrary
Library     BuiltIn
Resource    variables.robot

*** Keywords ***

Open Application
    ${driver_path}=    Evaluate
    ...    webdriver_manager.chrome.ChromeDriverManager().install()
    ...    modules=webdriver_manager.chrome

    ${service}=    Evaluate
    ...    selenium.webdriver.chrome.service.Service($driver_path)
    ...    modules=selenium.webdriver.chrome.service

    ${options}=    Evaluate
    ...    selenium.webdriver.ChromeOptions()
    ...    modules=selenium.webdriver

    Call Method    ${options}    add_argument    --incognito
    Call Method    ${options}    add_argument    --start-maximized

    Open Browser    ${URL}    ${BROWSER}
    ...    service=${service}
    ...    options=${options}

    Set Selenium Timeout    ${TIMEOUT}
    Wait Until Element Is Visible    ${USERNAME_FIELD}
    Log To Console    Application opened successfully


Login To Application
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    ${USERNAME_FIELD}
    Input Text    ${USERNAME_FIELD}    ${username}
    Input Password    ${PASSWORD_FIELD}    ${password}
    Wait Until Element Is Enabled    ${LOGIN_BUTTON}
    Click Button    ${LOGIN_BUTTON}
    Log To Console    Login credentials submitted

Verify Successful Login
    Wait Until Element Is Visible    ${SALES_FORM}
    Element Should Be Visible    ${SALES_FORM}
    Element Should Be Visible    ${LOGOUT_BUTTON}
    Log    Login successful
    Log To Console    Login verified successfully
    Capture Page Screenshot

Logout From Application
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}
    Click Element    ${LOGOUT_BUTTON}
    Log To Console    Logout button clicked

Verify Successful Logout
    Wait Until Element Is Visible    ${USERNAME_FIELD}
    Element Should Be Visible    ${LOGIN_BUTTON}
    Log    Logout successful
    Log To Console    Logout verified successfully
    Capture Page Screenshot

Close Application
    Close All Browsers
    Log To Console    Browser closed successfully

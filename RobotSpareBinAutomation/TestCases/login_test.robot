# Created by ajayk at 15-12-2026

*** Settings ***
Documentation    Validate login and logout functionality
...              of Robot Spare Bin Industries application.
Resource         ../Resources/keywords.robot
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***
TC01 Verify Login And Logout With Valid Credentials
    [Documentation]    Verify successful login using valid
    ...                credentials and logout functionality.
    [Tags]    Smoke    Regression    Login

    Login To Application    ${USERNAME}    ${PASSWORD}
    Verify Successful Login
    Logout From Application
    Verify Successful Logout

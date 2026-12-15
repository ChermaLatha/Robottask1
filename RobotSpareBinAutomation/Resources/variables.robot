
*** Variables ***
${URL}                 https://robotsparebinindustries.com/
${BROWSER}             chrome
${USERNAME}            maria
${PASSWORD}            thoushallnotpass
${TIMEOUT}             20s

# Login Page Locators
${USERNAME_FIELD}      xpath=//input[@id='username']
${PASSWORD_FIELD}      xpath=//input[@id='password']
${LOGIN_BUTTON}        xpath=//button[normalize-space()='Log in']

# Dashboard Locators
${SALES_FORM}          id=sales-form
${LOGOUT_BUTTON}       id=logout

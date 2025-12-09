*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}         http://the-internet.herokuapp.com/login
${USERNAME}    tomsmith
${PASSWORD}    SuperSecretPassword!
${PASSWORD_FAIL}    Password!           # Incorrect password
${USERNAME_FAIL}    tomholland          # Invalid username

*** Test Cases ***
Testcase 1 Login And Logout Test 
    Open Browser To Login Page
    Input Login Credentials
    Verify Login Success Message
    Click Logout Button
    Verify Logout Success Message
    Sleep    1 
    Close Browser

Testcase 2 Login failed - Password incorrect 
    Open Browser To Login Page
    Input Invalid Login Credentials
    Verify Login Failed Message
    Sleep    1
    Close Browser

Testcase 3 Login Failed Due To Invalid Username
    
    Open Browser To Login Page
    Input Invalid Username And Password
    Verify Invalid Username Message
    Sleep    1
    Close Browser


*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Page Should Contain Element    id=username
    

Input Login Credentials
    Input Text    id=username    ${USERNAME}
    Input Text    id=password    ${PASSWORD}
    Click Button    css=button.radius

Verify Login Success Message
    Page Should Contain    You logged into a secure area!

Click Logout Button
    Click Element    css=a.button.secondary.radius

Verify Logout Success Message
    Page Should Contain    You logged out of the secure area!


Input Invalid Login Credentials
    Input Text    id=username    ${USERNAME}
    Input Text    id=password    ${PASSWORD_FAIL}
    Click Button    css=button.radius

Verify Login Failed Message
    Page Should Contain    Your password is invalid!

Input Invalid Username And Password
    Input Text    id=username    ${USERNAME_FAIL}
    Input Text    id=password    ${PASSWORD}
    Click Button    css=button.radius

Verify Invalid Username Message
    Page Should Contain    Your username is invalid!
    

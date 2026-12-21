*** Settings ***
Library         SeleniumLibrary
# Library         Dialogs
Resource        CommonKeywords.robot

*** Keywords ***
user navigates to register page
    CommonKeywords.Wait until element is ready then click element    xpath=//button[text()="สมัครสมาชิก"]
    
user regist to future skill with ${username} , ${name} , ${surname} , ${phone_number} and ${password}
    CommonKeywords.Wait until element is ready then input text    name=email    ${username}
    CommonKeywords.Wait until element is ready then input text    name=firstName    ${name}
    CommonKeywords.Wait until element is ready then input text    name=lastName    ${surname}
    CommonKeywords.Wait until element is ready then input text    name=phoneNumber    ${phone_number}
    CommonKeywords.Wait until element is ready then input text    name=newPassword    ${password}
    CommonKeywords.Wait until element is ready then input text    name=confirmPassword    ${password}
    CommonKeywords.Wait until element is ready then click element    name=consent
    CommonKeywords.Wait until element is ready then click element    xpath=//button[text()="สมัครสมาชิก"]
    # Pause Execution
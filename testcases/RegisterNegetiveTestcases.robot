*** Settings ***
Library          SeleniumLibrary
Resource         ../keywords/RegisterPageKeywords.robot
Variables        ../resources/config/config.yaml
Variables        ../resources/testdata/testdata.yaml
Test Setup       Run Keywords    Open Browser    ${baseUrl}    chrome    AND    Maximize Browser Window
Test Teardown    Close Browser
Test Template    Verify Invalid Registration Scenario

*** Test Cases ***                                  ${USERNAME}        ${NAME}    ${SURNAME}    ${PHONE}             ${PASSWORD}    ${EXPECTED_ERROR}
Register Fails With Empty Email                     ${empty_value}     ${name}    ${surname}    ${phone_number}      ${password}    กรุณากรอกอีเมลของคุณ
Register Fails With Invalid Email Format            ${invalid_email}   ${name}    ${surname}    ${phone_number}      ${password}    กรุณากรอกอีเมลให้ถูกต้อง
Register Fails With Phone Shorter Than 10 Digits    ${email}           ${name}    ${surname}    ${short_phone}       ${password}    เบอร์โทรศัพท์ไม่ถูกต้อง
Register Fails With Phone Not Starting With 0       ${email}           ${name}    ${surname}    ${non_zero_phone}    ${password}    เบอร์โทรศัพท์ไม่ถูกต้อง

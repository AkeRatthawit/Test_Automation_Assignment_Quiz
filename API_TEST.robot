*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://reqres.in
${ENDPOINT}    /api/users/12
${ENDPOINT_FAIL}     /api/users/1234


*** Test Cases ***
Get user profile success
    Create API Session
    Send GET Request For User
    Verify Response Status Code Is 200
    Parse Response Body
    Validate User Response Data

Verify GET User Not Found
    Create API Session
    Send GET Request For Nonexistent User
    Verify Response Status Code Is 404
    Verify Empty Response Body


*** Keywords ***
Create API Session
    Create Session    reqres    ${BASE_URL}  verify=True

Send GET Request For User
    ${response}=    GET On Session   reqres    ${ENDPOINT}
    Set Suite Variable    ${response}

Verify Response Status Code Is 200
    Should Be Equal As Integers    ${response.status_code}    200

Parse Response Body
    ${body}=    To Json    ${response.content}
    ${data}=    Get From Dictionary    ${body}    data
    Set Suite Variable    ${data}

Validate User Response Data
    Should Be Equal As Integers    ${data['id']}           12
    Should Be Equal               ${data['email']}        rachel.howell@reqres.in
    Should Be Equal               ${data['first_name']}   Rachel
    Should Be Equal               ${data['last_name']}    Howell
    Should Be Equal               ${data['avatar']}       https://reqres.in/img/faces/12-image.jpg


Send GET Request For Nonexistent User
    ${response}=    GET On Session    reqres    ${ENDPOINT_FAIL}
    Set Suite Variable    ${response}

Verify Response Status Code Is 404
    Should Be Equal As Integers    ${response.status_code}    404

Verify Empty Response Body
    ${text}=    Convert To String    ${response.text}
    Should Be Equal    ${text}    {}

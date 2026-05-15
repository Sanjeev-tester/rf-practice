*** Settings ***
Library             RequestsLibrary
Library             Collections
Library             String

*** Variables ***
${BASE_URL}         https://jsonplaceholder.typicode.com

*** Test Cases ***
GET All Users
    Create Session      mysession    ${BASE_URL}
    ${response}=        GET On Session    mysession    /users
    Status Should Be    200    ${response}
    Log                 Response status: ${response.status_code}
    Log                 Response body: ${response.text}

GET Single User By ID
    Create Session      mysession    ${BASE_URL}
    ${response}=        GET On Session    mysession    /users/1
    Status Should Be    200    ${response}
    ${body}=            Set Variable    ${response.json()}
    Should Be Equal     ${body}[name]    Leanne Graham
    Log                 User name: ${body}[name]
    Log                 User email: ${body}[email]

POST Create New Post
    Create Session      mysession    ${BASE_URL}
    ${body}=            Create Dictionary
    ...                 title=Test Post
    ...                 body=This is test body
    ...                 userId=${1}
    ${response}=        POST On Session    mysession    /posts    json=${body}
    Status Should Be    201    ${response}
    ${res_body}=        Set Variable    ${response.json()}
    Should Be Equal     ${res_body}[title]    Test Post
    Log                 Created post ID: ${res_body}[id]

DELETE A Post
    Create Session      mysession    ${BASE_URL}
    ${response}=        DELETE On Session    mysession    /posts/1
    Status Should Be    200    ${response}
    Log                 Delete successful!

Verify Response Headers
    Create Session      mysession    ${BASE_URL}
    ${response}=        GET On Session    mysession    /users/1
    ${content_type}=    Set Variable    ${response.headers}[Content-Type]
    Should Contain      ${content_type}    application/json
    Log                 Content-Type: ${content_type}
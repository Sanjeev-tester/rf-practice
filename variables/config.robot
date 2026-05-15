*** Variables ***
${URL}              https://the-internet.herokuapp.com
${BROWSER}          chrome
${USERNAME}         tomsmith
${PASSWORD}         SuperSecretPassword!
@{USERNAMES}        tomsmith        wronguser       tomsmith
@{PASSWORDS}        SuperSecretPassword!    wrongpass       wrongpass
@{EXPECTED}         success         fail            fail

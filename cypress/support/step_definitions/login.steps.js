import { Given, When, Then, DataTable } from '@badeball/cypress-cucumber-preprocessor';

Given(`que estou na página de login`, () => {
    cy.visit('login.html')
});

When(`eu informo o email {string} e a senha {string}`, (email, senha) => {
    cy.get('#email').clear()
    cy.get('#password').clear()

    if (email) {
        cy.get('#email').type(email)
    }

    if (senha) {
        cy.get('#password').type(senha)
    }
});

When(`clico no botão de login`, () => {
    cy.get('#login-btn').click()
});

Then(`devo ver {string}`, (resultado) => {
    cy.url().should('contain', resultado)
});

Then(`devo validar mensagem {string}`, (mensagem) => {
    //validaçao de classe para a senha
    if (mensagem === "Senha é obrigatória") { 
        cy.get('#password').should('have.class', 'is-invalid');
    }else {
        cy.contains(mensagem).should('be.visible');
    }
});
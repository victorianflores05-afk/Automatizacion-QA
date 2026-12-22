describe('Proceso de compra en SauceDemo', () => {
  it('debe realizar una compra de dos productos correctamente', () => {
    // Abrir la página
    cy.visit('https://www.saucedemo.com/')

    // Autenticarse
    cy.get('#user-name').type('standard_user')
    cy.get('#password').type('secret_sauce')
    cy.get('#login-button').click()

    // Validar que ingresó al catálogo
    cy.url().should('include', 'inventory.html')

    // Agregar dos productos
    cy.get('[data-test="add-to-cart-sauce-labs-backpack"]').click()
    cy.get('[data-test="add-to-cart-sauce-labs-bike-light"]').click()

    // Validar que existen dos productos en el carrito
    cy.get('.shopping_cart_badge').should('have.text', '2')

    // Visualizar el carrito
    cy.get('.shopping_cart_link').click()
    cy.url().should('include', 'cart.html')
    cy.get('.cart_item').should('have.length', 2)

    // Validar los productos seleccionados
    cy.contains('.inventory_item_name', 'Sauce Labs Backpack')
      .should('be.visible')

    cy.contains('.inventory_item_name', 'Sauce Labs Bike Light')
      .should('be.visible')

    // Iniciar la compra
    cy.get('#checkout').click()

    // Completar el formulario
    cy.get('#first-name').type('Victoria')
    cy.get('#last-name').type('Flores')
    cy.get('#postal-code').type('170101')
    cy.get('#continue').click()

    // Finalizar la compra
    cy.get('#finish').click()

    // Validar la confirmación
    cy.url().should('include', 'checkout-complete.html')

    cy.get('.complete-header')
      .should('contain', 'Thank you for your order!')

    // Guardar evidencia
    cy.screenshot('compra-dos-productos-exitosa')
  })
})
@EP04 @HU20 @funcional
Feature: HU20 - Registro de respuestas
  Como recién egresado
  Quiero que mis respuestas sean registradas durante la simulación
  Para que puedan ser analizadas posteriormente

  Background:
    Given el recién egresado se encuentra en una simulación activa de 10 preguntas

  @AT20.1 @positivo
  Scenario: Respuesta registrada y asociada a su pregunta
    Given el sistema muestra la pregunta 1 de 10
    When el recién egresado escribe y confirma su respuesta
    Then el sistema almacena la respuesta con los siguientes datos:
      | campo        | valor                           |
      | Simulación   | identificador de la simulación  |
      | Pregunta     | 1                               |
      | Respuesta    | texto ingresado por el usuario  |
      | Fecha y hora | momento de la confirmación      |
    And muestra la pregunta 2 de 10

  @AT20.2 @negativo
  Scenario: Intento de continuar sin respuesta
    Given el sistema muestra la pregunta 1 de 10
    And el recién egresado no ha escrito ninguna respuesta
    When selecciona la opción "Siguiente"
    Then el sistema no registra información
    And solicita ingresar una respuesta antes de continuar

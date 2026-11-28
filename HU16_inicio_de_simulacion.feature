@EP04 @HU16 @funcional
Feature: HU16 - Inicio de simulación
  Como recién egresado
  Quiero iniciar una simulación de entrevista
  Para comenzar mi práctica cuando esté preparado

  Background:
    Given el recién egresado ha iniciado sesión en InterviewAI
    And tiene registrado su perfil profesional
    And se encuentra en la pantalla "Configura tu entrevista"

  @AT16.1 @positivo
  Scenario: Simulación iniciada con una configuración completa
    Given el recién egresado completó la configuración de la entrevista:
      | campo                 | valor                       |
      | Puesto laboral        | Analista de Sistemas Junior |
      | Área profesional      | Tecnología / Sistemas       |
      | Tipo de entrevista    | Técnica                     |
      | Nivel de dificultad   | Intermedio                  |
      | Cantidad de preguntas | 10                          |
    When selecciona la opción "Iniciar simulación"
    Then el sistema crea la sesión de entrevista
    And presenta la primera pregunta correspondiente al perfil y a la configuración seleccionados

  @AT16.2 @negativo
  Scenario Outline: Inicio bloqueado por configuración pendiente
    Given el recién egresado no ha completado el campo "<campo_pendiente>"
    When selecciona la opción "Iniciar simulación"
    Then el sistema impide el inicio de la simulación
    And muestra el mensaje "<mensaje>"

    Examples:
      | campo_pendiente       | mensaje                             |
      | Puesto laboral        | Selecciona un puesto laboral        |
      | Tipo de entrevista    | Selecciona un tipo de entrevista    |
      | Nivel de dificultad   | Selecciona un nivel de dificultad   |
      | Cantidad de preguntas | Selecciona la cantidad de preguntas |

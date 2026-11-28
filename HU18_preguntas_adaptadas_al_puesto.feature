@EP04 @HU18 @funcional
Feature: HU18 - Preguntas adaptadas al puesto
  Como recién egresado
  Quiero recibir preguntas relacionadas con el puesto seleccionado
  Para practicar contenidos relevantes para mi objetivo profesional

  @AT18.1 @positivo
  Scenario Outline: Preguntas relacionadas con el puesto seleccionado
    Given el recién egresado seleccionó el puesto "<puesto>"
    When inicia la simulación
    Then el sistema muestra preguntas relacionadas con las competencias y características del puesto "<puesto>"
    And al menos una pregunta evalúa la competencia "<competencia>"

    Examples:
      | puesto                      | competencia                    |
      | Analista de Sistemas Junior | Análisis de requisitos         |
      | Practicante de Marketing    | Comunicación con clientes      |
      | Asistente Contable          | Manejo de estados financieros  |

  @AT18.2 @negativo
  Scenario: Puesto laboral no definido
    Given el recién egresado no tiene un puesto laboral seleccionado
    When intenta iniciar una simulación personalizada
    Then el sistema no genera las preguntas
    And solicita seleccionar un puesto laboral antes de continuar

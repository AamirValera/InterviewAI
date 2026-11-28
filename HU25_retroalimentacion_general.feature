@EP05 @HU25 @funcional
Feature: HU25 - Retroalimentación general
  Como recién egresado
  Quiero recibir un resumen de mi desempeño al finalizar la simulación
  Para conocer mis principales fortalezas y aspectos por mejorar

  @AT25.1 @positivo
  Scenario: Resumen de desempeño al finalizar la simulación
    Given el recién egresado finalizó correctamente una simulación de 10 preguntas
    When accede a sus resultados
    Then InterviewAI muestra el siguiente resumen:
      | indicador          | valor  |
      | Resultado general  | 78/100 |
      | Claridad           | 82 %   |
      | Estructura         | 75 %   |
      | Muletillas         | 6      |
      | Pausas prolongadas | 3      |
    And muestra sus principales fortalezas
    And muestra sus principales aspectos por mejorar

  @AT25.2 @negativo
  Scenario Outline: Simulación abandonada antes de terminar
    Given el recién egresado respondió <respondidas> de <total> preguntas y abandonó la simulación
    When intenta visualizar la retroalimentación general
    Then el sistema informa que no existen datos suficientes para generar un análisis completo

    Examples:
      | respondidas | total |
      | 0           | 10    |
      | 3           | 10    |
      | 2           | 5     |

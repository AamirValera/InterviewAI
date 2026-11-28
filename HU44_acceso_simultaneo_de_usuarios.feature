@EP09 @HU44 @no_funcional @concurrencia
Feature: HU44 - Acceso simultáneo de usuarios
  Como recién egresado
  Quiero poder realizar una simulación aunque otros usuarios estén utilizando InterviewAI al mismo tiempo
  Para practicar sin que el servicio se vea afectado

  @AT44.1 @positivo
  Scenario: Varios usuarios realizan simulaciones al mismo tiempo
    Given los siguientes usuarios tienen una simulación activa al mismo tiempo:
      | usuario  | puesto                      | pregunta_actual |
      | aamirv   | Analista de Sistemas Junior | 3               |
      | vandrade | Practicante de Marketing    | 5               |
      | usuariox | Asistente Contable          | 1               |
    When cada usuario registra su respuesta
    Then cada respuesta se guarda solo en la simulación de su propio usuario
    And ningún usuario ve preguntas, respuestas ni resultados de otro usuario

  @AT44.2 @negativo
  Scenario: Sobrecarga del sistema
    Given la cantidad de usuarios simultáneos supera la capacidad normal de la plataforma
    And el recién egresado ya registró 4 respuestas en su simulación
    When intenta enviar su siguiente respuesta
    Then el sistema informa que la operación puede demorar más de lo habitual
    And conserva las 4 respuestas registradas previamente

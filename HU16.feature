# language: es
@EP06 @HU16 @funcional
Característica: HU16 Definición del precio base por hora
  Epic EP06 · Precios y pagos (Equivalente Cap. III: HU09)
  Como dueño de cochera, quiero definir un precio base por hora, para controlar cuánto cobro por mi espacio.

  # Criterio de origen: HU16-AC01
  Escenario: AC01 · Registro de precio base estándar por hora (positivo)
    Dado que el propietario está en la pantalla de edición de tarifas de su cochera
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | precio_base | S/ 5.00 |
    Cuando el propietario ingresa "5.00" como precio base por hora y presiona "Guardar"
    Entonces el sistema registra S/ 5.00 y lo muestra como tarifa estándar de la cochera

  # Criterio de origen: HU16-AC02
  Esquema del escenario: AC02 · Validación de valores inválidos o fuera de rango para el precio base (negativo)
    Dado que el propietario edita la tarifa base por hora de su cochera
    Cuando ingresa "<valor_ingresado>" y presiona "Guardar"
    Entonces el sistema muestra "<resultado_esperado>" y no guarda el cambio

    Ejemplos:
      | valor_ingresado | resultado_esperado |
      | 0 | Error: el precio debe estar entre S/ 1.00 y S/ 30.00 |
      | -2.00 | Error: el precio debe estar entre S/ 1.00 y S/ 30.00 |
      | 0.99 | Error: el precio debe estar entre S/ 1.00 y S/ 30.00 |
      | 30.01 | Error: el precio debe estar entre S/ 1.00 y S/ 30.00 |
      | abc | Error: ingresa un monto numérico |

  # Criterio de origen: HU16-AC03
  Esquema del escenario: AC03 · Validación de valores límite permitidos para el precio base (positivo)
    Dado que el propietario edita la tarifa base por hora de su cochera
    Cuando ingresa "<valor_ingresado>" y presiona "Guardar"
    Entonces el sistema guarda "S/ <valor_ingresado>" como tarifa estándar

    Ejemplos:
      | valor_ingresado |
      | 1.00 |
      | 5.00 |
      | 30.00 |

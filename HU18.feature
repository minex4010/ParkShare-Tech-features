# language: es
@EP06 @HU18 @funcional
Característica: HU18 Pago de la reserva en la app
  Epic EP06 · Precios y pagos (Equivalente Cap. III: HU05)
  Como conductor, quiero pagar la reserva con tarjeta o billetera digital dentro de la app, para completarla sin efectivo.

  # Criterio de origen: HU18-AC01
  Escenario: AC01 · Pago exitoso (positivo)
    Dado que la reserva está "Aceptada, pendiente de pago" y el conductor revisó el resumen con el total
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | medio_pago | Tarjeta vinculada o Yape/Plin |
      | total | S/ 24.00 |
    Cuando elige tarjeta o billetera digital y presiona "Pagar"
    Entonces la pasarela procesa el cobro, la reserva pasa a "Pagada" y ParkShare genera el código QR de la reserva y el comprobante digital

  # Criterio de origen: HU18-AC02
  Escenario: AC02 · Pago rechazado (negativo)
    Dado que la tarjeta es rechazada o no tiene fondos
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_tarjeta | Fondos insuficientes |
      | plazo_pago | 30 minutos |
    Cuando la pasarela devuelve un error
    Entonces la reserva sigue "Pendiente de pago" hasta que venza el plazo de 30 minutos, la app permite elegir otro medio de pago y no se genera el QR

  # Criterio de origen: HU18-AC03
  Escenario: AC03 · Cargo por tiempo adicional (alterno)
    Dado que el conductor registró su salida después de la hora de fin sin haber extendido la reserva
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | exceso_tiempo | 20 minutos |
      | fraccion_cobro | 15 minutos |
    Cuando ParkShare calcula el tiempo excedido
    Entonces cobra el exceso por fracciones de 15 minutos a la tarifa por hora vigente, con el medio de pago registrado, y emite el comprobante

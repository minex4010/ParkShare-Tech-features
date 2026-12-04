# language: es
@EP06 @HU17 @funcional
Característica: HU17 Ajuste dinámico y desglose del precio
  Epic EP06 · Precios y pagos (Equivalente Cap. III: HU10)
  Como conductor, quiero ver el ajuste por demanda antes de pagar, para decidir sin sorpresas.

  # Criterio de origen: HU17-AC01
  Esquema del escenario: AC01 · Desglose del precio según el ajuste por demanda (positivo)
    Dado que la cochera tiene un precio base de S/ <precio_base> por hora y la zona tiene un ajuste de <ajuste>
    Cuando el conductor elige un bloque de <horas> horas y abre el resumen de pago
    Entonces ParkShare muestra "Precio base: S/ <subtotal>", "Ajuste: S/ <monto_ajuste>" y "Total: S/ <total>"

    Ejemplos:
      | precio_base | horas | ajuste | subtotal | monto_ajuste | total |
      | 5.00 | 4 | +20 % | 20.00 | 4.00 | 24.00 |
      | 5.00 | 4 | +30 % | 20.00 | 6.00 | 26.00 |
      | 5.00 | 4 | -20 % | 20.00 | -4.00 | 16.00 |
      | 8.00 | 2 | +10 % | 16.00 | 1.60 | 17.60 |

  # Criterio de origen: HU17-AC02
  Esquema del escenario: AC02 · Aplicación de límites de ajuste dinámico (+30 % y -20 %) (alterno)
    Dado que la regla de demanda calcula un ajuste de <ajuste_calculado> para una zona
    Cuando ParkShare determina la tarifa dinámica aplicable
    Entonces aplica el tope permitido de "<ajuste_aplicado>" y registra el porcentaje realmente aplicado

    Ejemplos:
      | ajuste_calculado | ajuste_aplicado |
      | +45 % | +30 % |
      | +31 % | +30 % |
      | +30 % | +30 % |
      | +10 % | +10 % |
      | -20 % | -20 % |
      | -35 % | -20 % |

  # Criterio de origen: HU17-AC03
  Escenario: AC03 · Reserva sin ajuste por demanda en horario normal (positivo)
    Dado que la cochera tiene un precio base de S/ 5.00 por hora y la zona se encuentra en demanda normal (0 %)
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | horas | 2 |
      | ajuste | 0 % |
    Cuando el conductor abre el resumen de pago
    Entonces ParkShare muestra "Precio base: S/ 10.00", "Ajuste: S/ 0.00" y "Total: S/ 10.00"

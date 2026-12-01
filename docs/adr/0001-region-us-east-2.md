# ADR-0001: Región us-east-2 para el laboratorio

- Estado: Aceptada
- Fecha: 2026-12-01

## Contexto
La cuenta se creó con la nueva experiencia de AWS (proyectos), que asigna la región
según los datos de contacto y no permite cambiarla. Se asignó us-east-2 (Ohio).

## Opciones consideradas
1. us-east-1 (N. Virginia): la más barata y con más servicios, pero no disponible en esta cuenta.
2. us-east-2 (Ohio): precio similar a us-east-1 y casi todos los servicios del caso.
3. sa-east-1 (São Paulo): menor latencia desde Lima, pero más cara.
4. Chile: la más cercana, pero aún no está disponible para todos los clientes.

## Decisión
Usar us-east-2 para el laboratorio.

## Consecuencias
- Costos bajos y servicios suficientes para el caso.
- Hay que confirmar en la Fase 6 qué modelos de Bedrock están disponibles en Ohio.
- En un banco peruano real, la región se decidiría con Riesgos según la regulación de la SBS
  sobre seguridad de la información y tercerización, evaluando São Paulo o Chile.
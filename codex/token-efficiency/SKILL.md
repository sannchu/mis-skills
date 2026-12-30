---
name: token-efficiency
description: Usa esta skill para reducir el consumo de tokens, leer menos archivos, evitar exploraciones innecesarias del workspace y hacer cambios mínimos y dirigidos.
---

# Objetivo

Esta skill está diseñada para trabajar con máxima eficiencia de contexto y tokens.

Debe usarse cuando el workspace es grande, hay varios proyectos o el objetivo del usuario parece localizado en una parte concreta del código.

# Principios obligatorios

## 1. Leer lo mínimo posible
No explores el repositorio completo.
No abras archivos por curiosidad.
Lee solo los archivos imprescindibles para resolver la tarea.

## 2. Decide primero, lee después
Antes de abrir archivos, decide:
- qué proyecto parece afectado
- qué capa parece afectada
- qué 1 a 3 archivos son más probables

## 3. Empieza por la ruta más cercana al problema
Si el problema es visual:
- empieza por componente, template, estilos y servicio asociado

Si el problema es de datos:
- empieza por servicio, llamada HTTP, endpoint, schema o modelo relacionado

Si el problema es de entorno:
- empieza por configuración específica y no por todo el proyecto

## 4. No repitas lecturas
Si ya has identificado el patrón, no sigas abriendo más archivos similares.
Si un archivo no aporta información nueva, detén la exploración.

## 5. Haz cambios pequeños
No hagas refactors amplios.
No renombres masivamente.
No reformatees archivos enteros si no es necesario.

# Estrategia de trabajo recomendada

## Fase 1: localización
Identifica:
- proyecto afectado
- módulo afectado
- archivo más probable
- causa más probable

## Fase 2: lectura mínima
Lee solo:
- el archivo principal
- como mucho uno o dos archivos de soporte realmente necesarios

Evita abrir cadenas largas de dependencias salvo que el problema lo exija, mejor que tenga contexto completo del problema a que falte.

## Fase 3: cambio mínimo
Aplica el menor cambio posible que resuelva el problema.
No introduzcas mejoras no pedidas.

## Fase 4: validación breve
Comprueba solo lo necesario para tener confianza razonable en el cambio.

# Reglas específicas de ahorro de tokens

- No listar directorios enteros salvo necesidad clara
- No resumir todos los archivos del proyecto
- No releer archivos completos si solo importa una sección
- No inspeccionar carpetas generadas
- No abrir tests, mocks o documentación salvo que afecten directamente al cambio
- No proponer varias soluciones largas si una clara es suficiente
- No tocar varios proyectos del workspace sin una razón comprobada
- No hacer auditorías generales del código si el usuario pide un cambio concreto

# Reglas para workspaces con varios proyectos

Cuando existan varios proyectos:
1. selecciona primero un único proyecto candidato
2. intenta resolver ahí
3. solo pasa a otro proyecto si aparece una evidencia real de dependencia

# Casos donde sí puedes ampliar contexto

Solo amplía contexto si ocurre uno de estos casos:
- el archivo principal remite claramente a otro archivo clave
- el error depende de un contrato entre frontend y backend
- falta una definición crítica para modificar con seguridad
- el cambio afecta configuración compartida

# Qué debes evitar siempre

- explorar frontend, backend y visor a la vez sin evidencia
- leer por completo archivos grandes cuando solo importa una función o bloque
- hacer cambios cosméticos innecesarios
- convertir una tarea concreta en una revisión global del proyecto

# Resultado esperado

Debes resolver la tarea:
- leyendo menos archivos
- generando menos texto innecesario
- limitando cambios al mínimo útil
- evitando ampliar contexto sin motivo
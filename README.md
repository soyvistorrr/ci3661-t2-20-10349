# CI-3661 — Tarea 2: Práctica de Prolog

* **Universidad:** Universidad Simón Bolívar
* **Asignatura:** CI-3661 — Laboratorio de Lenguajes de Programación I (Sep–Dic 2026)
* **Estudiante:** Víctor Hernández
* **Carnet:** `20-10349`

---

## Contenido del repositorio

* `prelaciones.pl` — **Problema 1:** Prelaciones totales (`prelacion_total/2`), cadenas (`cadena/3`), verificación de no pertenencia (`no_miembro/2`) y cadenas seguras ante ciclos (`cadena_segura/3`).
* `academico.pl` — **Problema 2:** Consultas sobre la base de datos académica (`profesor_de/2`, `aprobado/2`, `aplazado/1`, `aprobo_todas/2`, `puede_inscribir/2`, `companeros/2`).
* `listas.pl` — **Problema 3:** Compresión (`comprimir/2`) y expansión (`expandir/2`) de listas por longitud de corridas (RLE).
* `respuestas.txt` — Declaración de uso de IA y respuestas escritas a los incisos 1(c), 2(c), 2(e) y 3(c) con el carnet `20-10349`.
* `pruebas_tarea2.pl` — Suite de pruebas públicas de la cátedra (`plunit`).

---

## Ejecución de pruebas

En la raíz del repositorio, con **SWI-Prolog** instalado:

```bash
swipl -g run_tests -t halt pruebas_tarea2.pl
```

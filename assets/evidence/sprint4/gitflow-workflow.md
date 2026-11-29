# Convenciones de control de versiones

Aplicación a este aporte documental de Antony, 29-11-2026.

| Rama | Convención | Origen y destino |
| --- | --- | --- |
| main | Rama estable de releases | Recibe releases y hotfixes aceptados. Este trabajo no la modifica. |
| develop | Rama de integración | Recibe cada feature con sus commits originales y merge sin fast-forward. |
| feature | `feature/<objetivo-en-kebab-case>` | Parte de develop actualizado; se publica, se integra en develop y se eliminan sus referencias temporales. Ejemplos de este aporte: `feature/sprint-evidence-reconciliation`, `feature/sprint4-review-evidence`. |
| release | `release/<MAJOR.MINOR.PATCH>` | Se prepara desde develop; una vez aceptada, se integra en main y develop, recibe tag `vMAJOR.MINOR.PATCH` y se elimina la rama temporal. Ejemplo futuro: `release/4.0.0`, sujeto a compatibilidad y aceptación. |
| hotfix | `hotfix/<MAJOR.MINOR.PATCH>` | Parte de main; se integra en main y develop (o release activa), se etiqueta y se elimina. Ejemplo futuro: `hotfix/4.0.1`. |

SemVer 2.0.0: MAJOR cambia ante incompatibilidad de API; MINOR agrega funcionalidad compatible; PATCH corrige de forma compatible. Los números de ejemplo no son versiones creadas por este trabajo. Cada producto conserva su propio versionado: backend 2.0.0, Angular 3.0.0 y landing candidata identificada por SHA. El informe no hereda automáticamente ninguna de esas versiones.

Conventional Commits: `type(scope): description`, con descripción en inglés, minúsculas y punto final según la guía local. Se usa `docs` porque se modifica documentación y evidencias. Un cambio incompatible usa `!` o el footer `BREAKING CHANGE` cuando corresponda. El punto final es una convención del equipo, no una exigencia de la especificación. Los commits de merge conservan la frase solicitada `Merge branch 'feature/…' into develop` y se distinguen de los commits de contenido.

El complemento `git flow` no está instalado en este entorno. Se usan las operaciones Git equivalentes: `git switch -c feature/<nombre> develop` para Start, `git push -u origin feature/<nombre>` para Publish, `git merge --no-ff` desde develop para conservar el merge, `git push origin develop`, y eliminación de la feature local/remota después de confirmar que su punta es ancestro de develop. No se usa squash ni se reescribe el historial.

La solicitud del usuario prioriza integración final en develop, mensajes de merge visibles y ausencia de features temporales abiertas. Por ello se usa integración Git directa; no se afirma haber creado los PR sugeridos por la guía adjunta. Las operaciones remotas se consideran realizadas únicamente después de verificar su resultado. No se publican aplicaciones, tags ni releases dentro de este alcance.

Fuentes consultadas:

- [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/).
- [A successful Git branching model, Vincent Driessen](https://nvie.com/posts/a-successful-git-branching-model/).
- [What is GitFlow?, GitLab](https://about.gitlab.com/blog/what-is-gitflow/).
- [Gitflow workflow, Atlassian](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow).
- [git-flow cheatsheet, Daniel Kummer](https://danielkummer.github.io/git-flow-cheatsheet/index.html).
- [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html).

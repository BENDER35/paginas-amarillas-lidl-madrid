# Verificación del espejo bidireccional GitHub <-> GitLab

Proyecto: Páginas Amarillas de los Lidl de Madrid.

- GitHub (principal): `BENDER35/paginas-amarillas-lidl-madrid`
- GitLab (espejo): `BENDER_5000/paginas-amarillas-lidl-madrid`

## Mecanismos configurados

1. **GitHub → GitLab:** workflow `Mirror GitHub -> GitLab` (`.github/workflows/mirror-a-gitlab.yml`) hace `git push --mirror` en cada push/borrado, usando el secreto `GITLAB_MIRROR_TOKEN` (token de proyecto de GitLab, scopes `api` + `write_repository`, creado para este espejo el 13-12-2026, válido hasta el 2027-12-13).
2. **GitLab → GitHub:** job `mirror-a-github` de `.gitlab-ci.yml` (variable de CI `GITHUB_TOKEN`), reforzado por el job programado **«Espejo GitLab -> GitHub (programado)»** cada 15 minutos (`.github/workflows/espejo-gitlab-a-github-programado.yml`), que solo refleja referencias en las que GitLab va por delante (fast-forward) y ante divergencias no toca nada.
3. **Rescate manual:** `scripts/mirror_sync.sh` (solo fast-forward; si hay divergencia avisa y no toca nada).

Empujar referencias no crea commits nuevos, así que ambos sentidos terminan sin bucles: el segundo en llegar encuentra los mismos SHA.

## Pruebas realizadas (13-12-2026)

- **GitHub → GitLab:** este archivo se creó con un commit en GitHub; si aparece también en GitLab con el mismo SHA, el espejo en este sentido funciona.
- **GitLab → GitHub:** se añadió una línea a este archivo con un commit creado **directamente en GitLab** (vía API, proyecto `BENDER_5000/paginas-amarillas-lidl-madrid`), sin tocar GitHub; si esa línea aparece también en GitHub, el espejo en este sentido funciona. (El job programado de GitHub Actions lo refleja hacia GitHub; se lanzó manualmente para la prueba.)
- Verificación con `git ls-remote`: mismo SHA en `main` y en la etiqueta `v1.0.0` en ambos lados.
- **CI:** workflow `Probar (Java + .NET)` en verde.

Nota: si los pipelines de GitLab muestran `ci_quota_exceeded` (cuota de minutos agotada), no es un fallo del código: el job `mirror-a-github` está definido y funcionará cuando haya minutos; mientras tanto el espejo GitLab → GitHub queda cubierto por el job programado de GitHub Actions y, en local, por `scripts/mirror_sync.sh`.

<!-- Prueba GitLab->GitHub: este comentario se añadió con un commit directo en GitLab (13-12-2026). Si aparece en GitHub, el espejo GL->GH funciona. -->

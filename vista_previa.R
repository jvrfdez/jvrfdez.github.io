# Construye las dos versiones del sitio (EN y ES) y lo abre en el navegador.
# Uso: abre sitio-web.Rproj en RStudio y ejecuta este script (Ctrl/Cmd + Shift + S).
# Requiere Quarto instalado (viene incluido en RStudio reciente).

system("quarto render --profile en")
system("quarto render --profile es --no-clean")

# Servidor local para ver el sitio tal como quedará en GitHub
if (!requireNamespace("servr", quietly = TRUE)) install.packages("servr")
servr::httd("_site")

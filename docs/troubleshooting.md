# Resolucion de incidencias

## Incidencia 1: seleccion incorrecta de interfaz

Apps2Samsung detectaba direcciones pertenecientes a interfaces
virtuales en lugar de la interfaz Wi-Fi de la red local.

### Diagnostico

El ordenador disponia de varias interfaces, incluyendo
Tailscale y adaptadores virtuales.

### Actuacion

Se identifico la direccion IPv4 correspondiente a la conexion
Wi-Fi y se configuro como Host PC IP en la television.

## Incidencia 2: modo desarrollador no reconocido

Apps2Samsung seguia indicando que el modo desarrollador no
estaba activo, aunque la television mostraba Developer Mode.

### Comprobaciones

- Modo desarrollador visible en Samsung Apps.
- Direccion del ordenador correctamente configurada.
- Puerto TCP 26101 accesible.
- Conexion SDB directa completada.

### Solucion

Se sustituyo el flujo automatizado de Apps2Samsung por
Tizen Studio, SDB y Tizen CLI.

La causa interna exacta del fallo de Apps2Samsung no quedo
demostrada.

## Incidencia 3: localizacion del paquete WGT

El paquete no estaba disponible inicialmente como archivo local.

Se consulto el catalogo de Apps2Samsung y se identifico el
repositorio de compilaciones Jellyfin Tizen Builds.

El paquete se obtuvo desde su publicacion en GitHub.

## Resultado final

La instalacion mediante Tizen CLI termino correctamente y
se verifico la reproduccion multimedia en el televisor.

## Lecciones aprendidas

- Verificar la conectividad antes de reinstalar herramientas.
- Diferenciar los fallos de una interfaz grafica de los
  problemas reales de comunicacion.
- Utilizar herramientas CLI para obtener diagnosticos directos.
- No modificar el firmware cuando existe una alternativa
  mediante herramientas de desarrollo.

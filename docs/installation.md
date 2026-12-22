# Procedimiento de instalacion

## Requisitos

- Television Samsung compatible con el modo desarrollador.
- Ordenador Windows conectado a la misma red.
- Tizen Studio con herramientas CLI.
- Paquete Jellyfin WGT compatible.

## Activar el modo desarrollador

1. Abrir Samsung Apps.
2. Introducir el codigo 12345.
3. Activar Developer Mode.
4. Introducir la direccion IPv4 local del ordenador.
5. Reiniciar la television.

## Comprobar conectividad

Los siguientes comandos solicitan la direccion del televisor
para evitar publicar datos privados de red.

```powershell
$tv = Read-Host "IPv4 de la television"
Test-NetConnection -ComputerName $tv -Port 26101
```

## Conexion mediante SDB

```powershell
$sdb = "C:\tizen-studio\tools\sdb.exe"
& $sdb connect "${tv}:26101"
& $sdb devices
```

En el equipo utilizado, el dispositivo fue identificado como UJ5500.

## Preparar el paquete

Se utilizo un paquete Jellyfin.wgt procedente del proyecto
Jellyfin Tizen Builds.

Version utilizada: 2026-12-16-2359.

Repositorio de origen:

https://github.com/jeppevinkel/jellyfin-tizen-builds

El archivo descargado tenia un tamano de 10768537 bytes.

SHA-256 calculado:

```
34E835A5BD6535BF475FA9ECC398D865BF7F1BFF43AE52727FCECC6F2C548683
```

El hash documenta la huella del archivo utilizado, pero no fue
contrastado con una suma publicada por el desarrollador.

## Instalar la aplicacion

```powershell
$tizen = "C:\tizen-studio\tools\ide\bin\tizen.bat"
$folder = "$env:USERPROFILE\Downloads\Jellyfin-Tizen"

& $tizen install -n Jellyfin.wgt -t UJ5500 -- $folder
```

El identificador del dispositivo debe adaptarse al resultado
de SDB en otras instalaciones.

## Resultado observado

- Identificador: AprZAARz4r.Jellyfin
- Codigo de resultado: cmd_ret0
- Duracion aproximada: 1 minuto y 13 segundos.
- Instalacion completada.
- Acceso a Jellyfin y reproduccion verificados.

No fue necesario volver a firmar el paquete en este caso concreto.
Esto no garantiza que otros modelos acepten el mismo paquete.

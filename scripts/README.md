# Scripts de diagnostico

## check-connection.ps1

Comprueba la accesibilidad del puerto TCP utilizado por SDB
y la presencia de las herramientas de Tizen Studio.

No instala aplicaciones ni modifica la configuracion
del ordenador o de la television.

```powershell
.\check-connection.ps1 -TVAddress (Read-Host "IPv4 de la TV")
```

Script de ejemplo preparado para este repositorio.
Pendiente de validacion practica.

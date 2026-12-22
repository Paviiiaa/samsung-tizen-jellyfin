<div align="center">

# Samsung Tizen - Jellyfin

### Recuperando la utilidad de una Smart TV de 2015

![Tizen](https://img.shields.io/badge/Tizen-2.3-00A9E0?style=for-the-badge)
![Samsung](https://img.shields.io/badge/Samsung-Smart_TV-1428A0?style=for-the-badge)
![Jellyfin](https://img.shields.io/badge/Jellyfin-Media_Server-9452A5?style=for-the-badge)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?style=for-the-badge)
![Status](https://img.shields.io/badge/Estado-Funcional-2EA44F?style=for-the-badge)

</div>

## Descripcion

Proyecto personal de investigacion, compatibilidad de software y
resolucion de problemas tecnicos.

El objetivo fue instalar un cliente Jellyfin en una television
Samsung de 2015 para acceder a un servidor multimedia domestico,
sin modificar el firmware, utilizar root ni adquirir hardware externo.

## Hardware y entorno

| Componente | Especificacion |
| --- | --- |
| Television | Samsung UE50J5500AKXXC |
| Ano | 2015 |
| Sistema operativo | Tizen 2.3 |
| Equipo de administracion | Lenovo ThinkPad |
| Sistema de administracion | Windows |
| Servidor multimedia | ASUS Homelab - Debian 13 |
| Herramientas | Tizen Studio, SDB y PowerShell |
| Formato de aplicacion | WGT |

## Arquitectura

```mermaid
flowchart LR
    PC["ThinkPad - Windows"]
    TV["Samsung Smart TV - Tizen"]
    SERVER["ASUS - Debian 13"]
    JF["Jellyfin Server"]

    PC -->|"SDB / TCP 26101"| TV
    TV -->|"Red local"| JF
    SERVER --> JF
```

## Problema inicial

La instalacion automatizada mediante Apps2Samsung no pudo
completarse correctamente, pese a que el modo desarrollador
estaba habilitado y la television era accesible por red.

Se opto por utilizar directamente las herramientas de desarrollo
de Tizen para diagnosticar la conexion e instalar el paquete.

## Solucion aplicada

1. Activacion del modo desarrollador.
2. Identificacion de la interfaz de red correcta.
3. Verificacion de conectividad TCP.
4. Instalacion de Tizen Studio.
5. Conexion directa mediante SDB.
6. Obtencion de un paquete Jellyfin WGT compatible.
7. Instalacion mediante Tizen CLI.
8. Verificacion de acceso y reproduccion multimedia.

## Resultado

- Aplicacion Jellyfin instalada correctamente.
- Conexion al servidor multimedia domestico.
- Reproduccion de contenido verificada.
- Sin modificaciones del firmware.
- Sin acceso root.
- Sin necesidad de dispositivos externos.

## Documentacion

| Apartado | Enlace |
| --- | --- |
| Instalacion | [Guia tecnica](docs/installation.md) |
| Resolucion de incidencias | [Troubleshooting](docs/troubleshooting.md) |
| Compatibilidad | [Hardware y software](docs/compatibility.md) |
| Diagnostico | [Scripts PowerShell](scripts/) |
| Evidencias | [Capturas](screenshots/) |

## Conocimientos aplicados

- Diagnostico de redes TCP/IP.
- Administracion de sistemas.
- Uso de herramientas CLI.
- Investigacion de compatibilidad.
- Automatizacion mediante PowerShell.
- Calculo de huellas digitales SHA-256.
- Reutilizacion de hardware.

## Proyecto relacionado

[ASUS Homelab](https://github.com/Paviiiaa/asus-homelab)

## Creditos

Este proyecto documenta la instalacion y puesta en funcionamiento
de software existente. No constituye un desarrollo propio de Jellyfin.

- [Jellyfin](https://github.com/jellyfin/jellyfin)
- [Jellyfin Tizen](https://github.com/jellyfin/jellyfin-tizen)
- [Jellyfin Tizen Builds](https://github.com/jeppevinkel/jellyfin-tizen-builds)
- [Tizen Studio](https://developer.tizen.org/)
- [Apps2Samsung](https://apps2samsung.com/)

## Autor

Adrian Pavia - Estudiante de Sistemas Microinformaticos y Redes.

Proyecto realizado como aprendizaje personal, con asistencia de
inteligencia artificial para investigacion, comandos y documentacion.

## English summary

Personal project documenting the successful installation of Jellyfin
on a 2015 Samsung Smart TV using Tizen Studio and SDB, without
firmware modifications or additional hardware.

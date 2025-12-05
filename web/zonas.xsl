<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- MATCH en jardinBotanico (está bien). Dentro usar rutas relativas -->
    <xsl:template match="jardinBotanico">

        <html lang="es">
        <head>
            <link href="../css/estilo.css" rel="stylesheet" />
            <meta charset="utf-8"/>
            <title>ZONAS</title>
        </head>

        <body>
            <header>
                <img src="../img/logotipo.png" alt="Reservas"/>
                <a href="zonas.xml">Zonas</a>
                <a href="plantas.xml">Plantas</a>
                <a href="actividades.xml">Actividades</a>
            </header>

            <main>
                <h1>ZONAS</h1>

                <table>
                    <tr>
                        <th>ZONA</th>
                        <th>Ubicación</th>
                        <th>Horario</th>
                    </tr>

                    <!-- RUTA RELATIVA: muestra todas las zonas -->
                    <xsl:for-each select="zonas/zona[number(substring-before(horarioapertura, ':')) &lt;= 10]">
                        <tr>
                            <td><xsl:value-of select="nombre"/></td>

                            <td>
                                <xsl:attribute name="class">
                                    <xsl:if test="contains(ubicacion, 'Exterior')">azul</xsl:if>
                                </xsl:attribute>
                                <xsl:value-of select="ubicacion"/>
                            </td>

                            <td>
                                <xsl:value-of select="horarioapertura"/> -
                                <xsl:value-of select="horariocierre"/>
                            </td>
                        </tr>
                    </xsl:for-each>

                </table>
            </main>

            <footer>
                <address>&#169; Desarrollado por info@birt.eus</address>
            </footer>

        </body>
        </html>
    </xsl:template>

</xsl:stylesheet>

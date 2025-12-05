<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">

        <html lang="es">
        <head>
            <link href="../css/estilo.css" rel="stylesheet"/>
            <meta charset="utf-8"/>
            <title>PLANTAS</title>
        </head>

        <body>
            <header>
                <img src="../img/logotipo.png" alt="Reservas"/>
                <a href="zonas.xml">Zonas</a>
                <a href="plantas.xml">Plantas</a>
                <a href="actividades.xml">Actividades</a>
            </header>

            <main id="jardinbotanico">
                <h1>PLANTAS</h1>

                <xsl:for-each select="jardinBotanico/plantas/planta">

                    <article class="articulo">

                        <!-- Foto de la planta -->
                        <img class="imagen">
                            <xsl:attribute name="src">../img/<xsl:value-of select="@foto"/></xsl:attribute>
                        </img>

                        <!-- Icono sol si es Alta -->
                        <xsl:if test="luminosidad='Alta'">
                            <img src="../img/Alta.png" class="alta-icono"/>
                        </xsl:if>

                        <!-- Enlace Wikipedia -->
                        <h2>
                            <a target="_blank">
                                <xsl:attribute name="href">
                                    https://es.wikipedia.org/wiki/<xsl:value-of select="@familia"/>
                                </xsl:attribute>
                                <xsl:value-of select="nombreComun"/>
                            </a>
                        </h2>

                        <!-- Luminosidad -->
                        <h3><xsl:value-of select="luminosidad"/></h3>

                    </article>

                </xsl:for-each>

            </main>

            <footer>
                <address>&#169; Desarrollado por info@birt.eus</address>
            </footer>

        </body>
        </html>

    </xsl:template>

</xsl:stylesheet>

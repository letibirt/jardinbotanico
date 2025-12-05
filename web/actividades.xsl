<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Variable del mes -->
    <xsl:variable name="mes" select="'11'"/>

    <xsl:template match="/">

        <html lang="es">
        <head>
            <link href="../css/estilo.css" rel="stylesheet"/>
            <meta charset="utf-8"/>
            <title>ACTIVIDADES</title>
        </head>

        <body>
            <header>
                <img src="../img/logotipo.png" alt="Reservas"/>
                <a href="zonas.xml">Zonas</a>
                <a href="plantas.xml">Plantas</a>
                <a href="actividades.xml">Actividades</a>
            </header>

            <main>
                <h1>Actividades del mes <xsl:value-of select="$mes"/></h1>

                <!-- Llamamos a las plantillas de actividad -->
                <xsl:apply-templates select="jardinBotanico/actividades/actividad[
                    substring(fechaHora,6,2) = $mes]">

                    <xsl:sort select="fechaHora" order="descending"/>
                </xsl:apply-templates>
            </main>

            <footer>
                <address>&#169; Desarrollado por info@birt.eus</address>
            </footer>

        </body>
        </html>

    </xsl:template>



    <!-- PLANTILLA PARA ACTIVIDAD -->
    <xsl:template match="actividad">

        <article class="actividades">

            <h4>
                <xsl:value-of select="titulo"/> -
                <xsl:value-of select="count(responsables/responsable)"/>
                <xsl:text> Responsable(s)</xsl:text>
            </h4>

            <h2>Fecha: <xsl:value-of select="substring(fechaHora,1,10)"/></h2>
            <h2>Hora: <xsl:value-of select="substring(fechaHora,12,5)"/></h2>
            <h2>Lugar: <xsl:value-of select="@sala"/></h2>

            <ul>
                <xsl:apply-templates select="responsables/responsable"/>
            </ul>

        </article>

    </xsl:template>



    <!-- PLANTILLA PARA RESPONSABLE -->
    <xsl:template match="responsable">
        <li>
            <xsl:value-of select="nomresponsable"/> -
            <xsl:value-of select="email"/>
        </li>
    </xsl:template>

</xsl:stylesheet>

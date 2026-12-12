<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Météo</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 30px; }
                    table { border-collapse: collapse; margin-bottom: 25px; width: 300px; }
                    th, td { border: 1px solid #999; padding: 6px 12px; text-align: center; }
                    th { background-color: #2c6e9b; color: white; }
                </style>
            </head>
            <body>
                <h1>Bulletin météo</h1>
                <xsl:apply-templates select="meteo/mesure"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="mesure">
        <h2>Mesure du <xsl:value-of select="@date"/></h2>
        <table>
            <tr>
                <th>Ville</th>
                <th>Température (°C)</th>
            </tr>
            <xsl:apply-templates select="ville"/>
        </table>
    </xsl:template>
    
    <xsl:template match="ville">
        <tr>
            <td><xsl:value-of select="@nom"/></td>
            <td><xsl:value-of select="@temperature"/></td>
        </tr>
    </xsl:template>
    
</xsl:stylesheet>
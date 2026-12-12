<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/2000/svg">
    
    <xsl:output method="xml" encoding="UTF-8" indent="yes" media-type="image/svg+xml"/>
    <xsl:variable name="base" select="420"/>
    <xsl:variable name="echelle" select="11"/>
    <xsl:variable name="largeurBarre" select="76 div count(/meteo/mesure)"/>
    
    <xsl:template match="/">
        <svg width="900" height="480" viewBox="0 0 900 480" font-family="Arial, sans-serif">
            <text x="450" y="30" font-size="20" font-weight="bold" text-anchor="middle">Températures par ville (°C)</text>
            <xsl:call-template name="graduation"/>
            <xsl:for-each select="meteo/mesure">
                <xsl:variable name="x" select="320 + (position() - 1) * 150"/>
                <rect x="{$x}" y="45" width="14" height="14">
                    <xsl:attribute name="fill"><xsl:call-template name="couleur"/></xsl:attribute>
                </rect>
                <text x="{$x + 20}" y="57" font-size="13"><xsl:value-of select="@date"/></text>
            </xsl:for-each>
        
            <xsl:for-each select="meteo/mesure[1]/ville">
                <xsl:variable name="nom" select="@nom"/>
                <xsl:variable name="x0" select="72 + (position() - 1) * 100"/>
                <xsl:variable name="rang" select="position()"/>
                
                <xsl:for-each select="/meteo/mesure">
                    <xsl:variable name="t" select="ville[@nom = $nom]/@temperature"/>
                    <xsl:if test="$t">
                        <xsl:variable name="h" select="$t * $echelle"/>
                        <xsl:variable name="x" select="$x0 + (position() - 1) * $largeurBarre"/>
                    
                        <xsl:variable name="debut" select="($rang - 1) * 0.2"/>
                        <xsl:variable name="duree" select="$debut + 1"/>
                        <xsl:variable name="k" select="$debut div $duree"/>
                        
                        <rect x="{$x}" y="{$base - $h}" width="{$largeurBarre - 2}" height="{$h}">
                            <xsl:attribute name="fill"><xsl:call-template name="couleur"/></xsl:attribute>
                            <title><xsl:value-of select="concat($nom, ' - ', @date, ' : ', $t, ' °C')"/></title>
                            <animate attributeName="height" values="0;0;{$h}" keyTimes="0;{$k};1"
                                dur="{$duree}s" fill="freeze"/>
                            <animate attributeName="y" values="{$base};{$base};{$base - $h}" keyTimes="0;{$k};1"
                                dur="{$duree}s" fill="freeze"/>
                        </rect>
                        
                        <text x="{$x + ($largeurBarre - 2) div 2}" y="{$base - $h - 5}"
                            font-size="12" text-anchor="middle">
                            <xsl:value-of select="$t"/>
                            <animate attributeName="opacity" values="0;0;1"
                                keyTimes="0;{$duree div ($duree + 0.3)};1"
                                dur="{$duree + 0.3}s" fill="freeze"/>
                        </text>
                    </xsl:if>
                </xsl:for-each>
                
                <text x="{$x0 + 37}" y="{$base + 20}" font-size="13" text-anchor="middle">
                    <xsl:value-of select="$nom"/>
                </text>
            </xsl:for-each>
            
            <!-- Axes -->
            <line x1="60" y1="{$base}" x2="870" y2="{$base}" stroke="black"/>
            <line x1="60" y1="70" x2="60" y2="{$base}" stroke="black"/>
        </svg>
    </xsl:template>
    
    <xsl:template name="graduation">
        <xsl:param name="v" select="0"/>
        <xsl:if test="$v &lt;= 30">
            <line x1="60" y1="{$base - $v * $echelle}" x2="870" y2="{$base - $v * $echelle}" stroke="#ddd"/>
            <text x="52" y="{$base - $v * $echelle + 4}" font-size="12" text-anchor="end">
                <xsl:value-of select="$v"/>
            </text>
            <xsl:call-template name="graduation">
                <xsl:with-param name="v" select="$v + 5"/>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>
   
    <xsl:template name="couleur">
        <xsl:choose>
            <xsl:when test="position() mod 2 = 1">#2c6e9b</xsl:when>
            <xsl:otherwise>#e8852b</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
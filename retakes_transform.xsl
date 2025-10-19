<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <!-- Ключ для поиска пересдач по преподавателю -->
    <xsl:key name="retake-by-teacher" match="retake" use="teacher"/>
    
    <!-- Ключ для поиска пересдач по теме -->
    <xsl:key name="retake-by-topic" match="retake" use="topics/topic"/>
    
    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Пересдачи в учебном заведении</title>
            </head>
            <body>
                <h1>Пересдачи в учебном заведении</h1>
                
                <!-- Предметы, которые курирует Петрова Е.В. -->
                <h3>Предметы, которые курирует Петрова Е.В.</h3>
                <ul>
                    <xsl:for-each select="key('retake-by-teacher', 'Петрова Е.В.')">
                        <li>
                            <xsl:value-of select="subject"/>
                        </li>
                    </xsl:for-each>
                </ul>
                
                <!-- Предметы, в которых рассматривается XML -->
                <h3>Предметы, в которых рассматривается XML</h3>
                <ul>
                    <xsl:for-each select="key('retake-by-topic', 'XML')">
                        <li>
                            <xsl:value-of select="subject"/>
                        </li>
                    </xsl:for-each>
                </ul>
                
                <!-- Предметы Петровой Е.В. с темой XML -->
                <h3>Предметы Петровой Е.В. с темой XML</h3>
                <ul>
                    <xsl:for-each select="key('retake-by-teacher', 'Петрова Е.В.')[topics/topic='XML']">
                        <li>
                            <xsl:value-of select="subject"/>
                        </li>
                    </xsl:for-each>
                </ul>
                
            </body>
        </html>
    </xsl:template>
    
</xsl:stylesheet>
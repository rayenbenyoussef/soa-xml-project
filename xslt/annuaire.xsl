<?xml version="1.0" encoding="UTF-8"?>
<!-- Transforms annuaire.xml into an HTML table of contacts -->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:a="http://www.example.com/annuaire">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- 1. Template matching the root: builds the page skeleton -->
  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Directory</title>
        <style>
          body { font-family: sans-serif; margin: 2em; }
          table { border-collapse: collapse; width: 100%; }
          th, td { border: 1px solid #999; padding: 6px 10px; text-align: left; }
          th { background: #333; color: #fff; }
          .verified { color: green; font-weight: bold; }
          .unverified { color: #b00; }
        </style>
      </head>
      <body>
        <h1>Directory (<xsl:value-of select="count(a:annuaire/a:contact)"/> contacts)</h1>
        <table>
          <tr>
            <th>ID</th><th>Name</th><th>Job</th><th>Born</th>
            <th>Nationality</th><th>Contact</th>
          </tr>
          <!-- 2. Iteration + sorting -->
          <xsl:for-each select="a:annuaire/a:contact">
            <xsl:sort select="a:name"/>
            <tr>
              <td><xsl:value-of select="@id"/></td>
              <td>
                <!-- 3. Conditional: title is optional -->
                <xsl:if test="a:title">
                  <xsl:value-of select="a:title"/><xsl:text> </xsl:text>
                </xsl:if>
                <xsl:value-of select="a:name"/>
              </td>
              <td><xsl:value-of select="a:jobTitle"/></td>
              <td><xsl:value-of select="a:birthdate"/></td>
              <td><xsl:value-of select="a:nationality"/></td>
              <td><xsl:apply-templates select="a:email | a:phone"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>

  <!-- 4. Template for email, with xsl:choose on the attribute -->
  <xsl:template match="a:email">
    <div>
      <xsl:value-of select="."/>
      <xsl:choose>
        <xsl:when test="@verified = 'yes'">
          <span class="verified"> &#10003; verified</span>
        </xsl:when>
        <xsl:otherwise>
          <span class="unverified"> (not verified)</span>
        </xsl:otherwise>
      </xsl:choose>
    </div>
  </xsl:template>

  <xsl:template match="a:phone">
    <div>Tel: <xsl:value-of select="."/></div>
  </xsl:template>

</xsl:stylesheet>

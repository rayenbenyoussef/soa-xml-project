<?xml version="1.0" encoding="UTF-8"?>
<!-- Transforms bibliotheque.xml into HTML: books table + shelves.
     Looks up author names in annuaire.xml with document(). -->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:b="http://www.example.com/bibliotheque"
    xmlns:a="http://www.example.com/annuaire">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- Variable: the other document, loaded once -->
  <xsl:variable name="authors" select="document('annuaire.xml')/a:annuaire"/>

  <!-- Key: fast lookup of a book by its id (used by the shelves) -->
  <xsl:key name="bookById" match="b:book" use="@id"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Library</title>
        <style>
          body { font-family: sans-serif; margin: 2em; }
          table { border-collapse: collapse; width: 100%; margin-bottom: 2em; }
          th, td { border: 1px solid #999; padding: 6px 10px; text-align: left; }
          th { background: #333; color: #fff; }
          .cheap { color: green; font-weight: bold; }
          .expensive { color: #b00; font-weight: bold; }
          .none { color: #888; font-style: italic; }
        </style>
      </head>
      <body>
        <h1>Library catalog</h1>

        <h2>Books</h2>
        <table>
          <tr><th>ID</th><th>Title</th><th>Author</th><th>Genre</th>
              <th>Price</th><th>Published</th><th>Description</th></tr>
          <xsl:apply-templates select="b:bibliotheque/b:book">
            <xsl:sort select="b:title"/>
          </xsl:apply-templates>
        </table>

        <h2>Shelves</h2>
        <xsl:apply-templates select="b:bibliotheque/b:shelf"/>

        <p>Total books: <xsl:value-of select="count(b:bibliotheque/b:book)"/>
           | Average price: <xsl:value-of select="format-number(sum(b:bibliotheque/b:book/b:price) div count(b:bibliotheque/b:book), '0.00')"/></p>
      </body>
    </html>
  </xsl:template>

  <xsl:template match="b:book">
    <tr>
      <td><xsl:value-of select="@id"/></td>
      <td><xsl:value-of select="b:title"/></td>
      <td>
        <!-- author name found in the other file -->
        <xsl:variable name="auth" select="$authors/a:contact[@id = current()/@authorRef]"/>
        <xsl:choose>
          <xsl:when test="$auth"><xsl:value-of select="$auth/a:name"/></xsl:when>
          <xsl:otherwise><xsl:value-of select="@authorRef"/> (unknown)</xsl:otherwise>
        </xsl:choose>
      </td>
      <td>
        <xsl:choose>
          <xsl:when test="b:genre"><xsl:value-of select="b:genre"/></xsl:when>
          <xsl:otherwise><span class="none">n/a</span></xsl:otherwise>
        </xsl:choose>
      </td>
      <td>
        <xsl:attribute name="class">
          <xsl:choose>
            <xsl:when test="b:price &lt; 10">cheap</xsl:when>
            <xsl:when test="b:price &gt; 40">expensive</xsl:when>
          </xsl:choose>
        </xsl:attribute>
        <xsl:value-of select="b:price"/>
      </td>
      <td><xsl:value-of select="b:publish_date"/></td>
      <td><xsl:value-of select="b:description"/></td>
    </tr>
  </xsl:template>

  <xsl:template match="b:shelf">
    <h3>Shelf <xsl:value-of select="@id"/></h3>
    <ul>
      <xsl:for-each select="b:bookRef">
        <li><xsl:value-of select="key('bookById', @ref)/b:title"/></li>
      </xsl:for-each>
    </ul>
  </xsl:template>

</xsl:stylesheet>

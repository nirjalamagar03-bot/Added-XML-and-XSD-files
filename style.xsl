<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
  <html>
  <head>
    <style>
      body { font-family: Arial, sans-serif; text-align: center; }
      
      .header {
        background-color: green;
        color: white;
        padding: 10px;
        font-weight: bold;
        font-size: 24px;
        margin-bottom: 5px;
      }
      
      .section {
        border: 1px solid #ddd;
        margin-bottom: 5px;
        padding: 15px;
      }
      
      .cat-title {
        color: green;
        font-weight: bold;
        text-decoration: underline;
        font-size: 20px;
        display: block;
        margin-bottom: 5px;
      }
      
      .item { display: block; font-size: 14px; font-weight: bold; }
      .green { color: green; }
      .red { color: red; }
      .blue { color: blue; }
      .orange { color: orange; }
    </style>
  </head>
  <body>
    <div class="header">Hello Everyone! Welcome to XML to CSS</div>
    
    <xsl:for-each select="course_data/category">
      <div class="section">
        <span class="cat-title"><xsl:value-of select="@name"/></span>
        <xsl:for-each select="item">
          <span class="item {@color}">
            <xsl:value-of select="."/>
          </span>
        </xsl:for-each>
      </div>
    </xsl:for-each>
  </body>
  </html>
</xsl:template>
</xsl:stylesheet>

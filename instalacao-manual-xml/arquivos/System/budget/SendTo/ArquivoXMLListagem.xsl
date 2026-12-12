<?xml version='1.0' encoding='UTF-8'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:msxsl="urn:schemas-microsoft-com:xslt" version="1.0" exclude-result-prefixes="msxsl">
  <xsl:include href="../Layouts/Listing/ListagemAgrupamento.xsl"/>
  <xsl:include href="ListagemCompatibilidadePlus.xsl"/>
  <xsl:output method="xml" encoding="utf-8" indent="yes"/>
  <xsl:template match="/" mode="exportDocument">
    <xsl:choose>
      <xsl:when test="LISTING/@ID='LISTING_STRUCTURED_W_OP' and not(//ITEM/PRICE) and not(LISTING/TOTALPRICES/*)">
        <xsl:variable name="normalized">
          <xsl:choose>
            <xsl:when test="//COSTCOMPONENTS">
              <xsl:copy-of select="LISTING"/>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="LISTING" mode="normalize"/>
            </xsl:otherwise>
          </xsl:choose>
        </xsl:variable>
        <xsl:apply-templates select="msxsl:node-set($normalized)/LISTING" mode="plusCompat"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:copy-of select="node()"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
<xsl:template match="/"><xsl:variable name="safeDocument"><xsl:apply-templates select="node()" mode="exportSafety"/></xsl:variable><xsl:apply-templates select="msxsl:node-set($safeDocument)" mode="exportDocument"/></xsl:template><xsl:template match="@*|node()" mode="exportSafety"><xsl:copy><xsl:apply-templates select="@*|node()" mode="exportSafety"/></xsl:copy></xsl:template><xsl:template match="ITEMSWITHOUTPRICE[ancestor::LISTING[@ID='LISTING_STRUCTURED_W_OP']]" mode="exportSafety"/></xsl:stylesheet>

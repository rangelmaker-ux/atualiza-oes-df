<?xml version='1.0' encoding='UTF-8'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:msxsl="urn:schemas-microsoft-com:xslt" version="1.0" exclude-result-prefixes="msxsl"><xsl:key name="sameItem" match="ITEM[not(@STRUCTURE='Y')]" use="concat(generate-id(ancestor::AMBIENT[1]),'|',@ID,'|',@REFERENCE,'|',@RULE,'|',@UNIT,'|',@WIDTH,'|',@HEIGHT,'|',@DEPTH,'|',@COMPONENT,'|',@DESCRIPTION,'|',@INVERTED,'|',@PLATECUTTINGROTATE,'|',@FAMILY,'|',@GROUP,'|',@OBSERVATIONS,'|',REFERENCES/ACAB/@REFERENCE,'|',REFERENCES/ACABAMENTO/@REFERENCE,'|',REFERENCES/ALTURA/@REFERENCE,'|',REFERENCES/ALTURA_FITA/@REFERENCE,'|',REFERENCES/ALT_PES/@REFERENCE,'|',REFERENCES/ALT_PORTA/@REFERENCE,'|',REFERENCES/ATRIB_DESC/@REFERENCE,'|',REFERENCES/BORDA/@REFERENCE,'|',REFERENCES/CODE/@REFERENCE,'|',REFERENCES/COMPLETE/@REFERENCE,'|',REFERENCES/COR/@REFERENCE,'|',REFERENCES/CORRE/@REFERENCE,'|',REFERENCES/DESC/@REFERENCE,'|',REFERENCES/DFIX/@REFERENCE,'|',REFERENCES/DFIX_ACAB/@REFERENCE,'|',REFERENCES/DIAMETRO/@REFERENCE,'|',REFERENCES/DOB/@REFERENCE,'|',REFERENCES/DOBRADICA/@REFERENCE,'|',REFERENCES/EMBUTIDA/@REFERENCE,'|',REFERENCES/ESPESSURA_FITA/@REFERENCE,'|',REFERENCES/EXTRA/@REFERENCE,'|',REFERENCES/FERRAGEM/@REFERENCE,'|',REFERENCES/FORMATO/@REFERENCE,'|',REFERENCES/GRUPO/@REFERENCE,'|',REFERENCES/ITEM_BASE/@REFERENCE,'|',REFERENCES/LADO/@REFERENCE,'|',REFERENCES/LARGURA/@REFERENCE,'|',REFERENCES/MAT/@REFERENCE,'|',REFERENCES/MATERIAL/@REFERENCE,'|',REFERENCES/MATERIAL_POR/@REFERENCE,'|',REFERENCES/MAXDEPTH/@REFERENCE,'|',REFERENCES/MAXWIDTH/@REFERENCE,'|',REFERENCES/MODEL/@REFERENCE,'|',REFERENCES/MODELO/@REFERENCE,'|',REFERENCES/ORIENTACAO/@REFERENCE,'|',REFERENCES/PAR/@REFERENCE,'|',REFERENCES/PESO_PORTA/@REFERENCE,'|',REFERENCES/PROFUNDIDADE/@REFERENCE,'|',REFERENCES/TAMANHO/@REFERENCE,'|',REFERENCES/TAMPO/@REFERENCE,'|',REFERENCES/TEM_PARCEIRO/@REFERENCE,'|',REFERENCES/THICKNESS/@REFERENCE,'|',REFERENCES/TIPO/@REFERENCE,'|',REFERENCES/TIPO_BASE/@REFERENCE,'|',REFERENCES/TIPO_DIV/@REFERENCE,'|',REFERENCES/TIPO_FITA/@REFERENCE,'|',REFERENCES/TIPO_FUN/@REFERENCE,'|',REFERENCES/TIPO_GAV/@REFERENCE,'|',REFERENCES/TIPO_LAT/@REFERENCE,'|',REFERENCES/TIPO_PRAT/@REFERENCE,'|',REFERENCES/TIP_ON/@REFERENCE,'|',REFERENCES/TIP_ON_POR/@REFERENCE,'|',REFERENCES/VOLUME/@REFERENCE,'|',substring(@UNIQUEID,1,string-length(@UNIQUEID)*number(boolean(REFERENCES/*[not(self::ACAB or self::ACABAMENTO or self::ALTURA or self::ALTURA_FITA or self::ALT_PES or self::ALT_PORTA or self::ATRIB_DESC or self::BORDA or self::CODE or self::COMPLETE or self::COR or self::CORRE or self::DESC or self::DFIX or self::DFIX_ACAB or self::DIAMETRO or self::DOB or self::DOBRADICA or self::EMBUTIDA or self::ESPESSURA_FITA or self::EXTRA or self::FERRAGEM or self::FORMATO or self::GRUPO or self::ITEM_BASE or self::LADO or self::LARGURA or self::MAT or self::MATERIAL or self::MATERIAL_POR or self::MAXDEPTH or self::MAXWIDTH or self::MODEL or self::MODELO or self::ORIENTACAO or self::PAR or self::PESO_PORTA or self::PROFUNDIDADE or self::TAMANHO or self::TAMPO or self::TEM_PARCEIRO or self::THICKNESS or self::TIPO or self::TIPO_BASE or self::TIPO_DIV or self::TIPO_FITA or self::TIPO_FUN or self::TIPO_GAV or self::TIPO_LAT or self::TIPO_PRAT or self::TIP_ON or self::TIP_ON_POR or self::VOLUME)] or SHAPE/*))))"/>
  <xsl:key name="family" match="ITEM[not(@STRUCTURE='Y')]" use="concat(generate-id(ancestor::AMBIENT[1]),'|',@FAMILY)"/>
  <xsl:template match="@*|node()" mode="normalize">
    <xsl:copy>
      <xsl:apply-templates select="@*|node()" mode="normalize"/>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="AMBIENT" mode="normalize">
    <xsl:copy>
      <xsl:copy-of select="@*|node()[not(self::CATEGORIES)]"/>
      <CATEGORIES>
        <xsl:for-each select=".//ITEM[not(@STRUCTURE='Y') and generate-id()=generate-id(key('family',concat(generate-id(ancestor::AMBIENT[1]),'|',@FAMILY))[1])]">
          <xsl:sort select="@FAMILY"/>
          <CATEGORY>
            <xsl:attribute name="DESCRIPTION">
              <xsl:value-of select="@FAMILY"/>
            </xsl:attribute>
            <ITEMS>
              <xsl:apply-templates select="key('family',concat(generate-id(ancestor::AMBIENT[1]),'|',@FAMILY))[generate-id()=generate-id(key('sameItem',concat(generate-id(ancestor::AMBIENT[1]),'|',@ID,'|',@REFERENCE,'|',@RULE,'|',@UNIT,'|',@WIDTH,'|',@HEIGHT,'|',@DEPTH,'|',@COMPONENT,'|',@DESCRIPTION,'|',@INVERTED,'|',@PLATECUTTINGROTATE,'|',@FAMILY,'|',@GROUP,'|',@OBSERVATIONS,'|',REFERENCES/ACAB/@REFERENCE,'|',REFERENCES/ACABAMENTO/@REFERENCE,'|',REFERENCES/ALTURA/@REFERENCE,'|',REFERENCES/ALTURA_FITA/@REFERENCE,'|',REFERENCES/ALT_PES/@REFERENCE,'|',REFERENCES/ALT_PORTA/@REFERENCE,'|',REFERENCES/ATRIB_DESC/@REFERENCE,'|',REFERENCES/BORDA/@REFERENCE,'|',REFERENCES/CODE/@REFERENCE,'|',REFERENCES/COMPLETE/@REFERENCE,'|',REFERENCES/COR/@REFERENCE,'|',REFERENCES/CORRE/@REFERENCE,'|',REFERENCES/DESC/@REFERENCE,'|',REFERENCES/DFIX/@REFERENCE,'|',REFERENCES/DFIX_ACAB/@REFERENCE,'|',REFERENCES/DIAMETRO/@REFERENCE,'|',REFERENCES/DOB/@REFERENCE,'|',REFERENCES/DOBRADICA/@REFERENCE,'|',REFERENCES/EMBUTIDA/@REFERENCE,'|',REFERENCES/ESPESSURA_FITA/@REFERENCE,'|',REFERENCES/EXTRA/@REFERENCE,'|',REFERENCES/FERRAGEM/@REFERENCE,'|',REFERENCES/FORMATO/@REFERENCE,'|',REFERENCES/GRUPO/@REFERENCE,'|',REFERENCES/ITEM_BASE/@REFERENCE,'|',REFERENCES/LADO/@REFERENCE,'|',REFERENCES/LARGURA/@REFERENCE,'|',REFERENCES/MAT/@REFERENCE,'|',REFERENCES/MATERIAL/@REFERENCE,'|',REFERENCES/MATERIAL_POR/@REFERENCE,'|',REFERENCES/MAXDEPTH/@REFERENCE,'|',REFERENCES/MAXWIDTH/@REFERENCE,'|',REFERENCES/MODEL/@REFERENCE,'|',REFERENCES/MODELO/@REFERENCE,'|',REFERENCES/ORIENTACAO/@REFERENCE,'|',REFERENCES/PAR/@REFERENCE,'|',REFERENCES/PESO_PORTA/@REFERENCE,'|',REFERENCES/PROFUNDIDADE/@REFERENCE,'|',REFERENCES/TAMANHO/@REFERENCE,'|',REFERENCES/TAMPO/@REFERENCE,'|',REFERENCES/TEM_PARCEIRO/@REFERENCE,'|',REFERENCES/THICKNESS/@REFERENCE,'|',REFERENCES/TIPO/@REFERENCE,'|',REFERENCES/TIPO_BASE/@REFERENCE,'|',REFERENCES/TIPO_DIV/@REFERENCE,'|',REFERENCES/TIPO_FITA/@REFERENCE,'|',REFERENCES/TIPO_FUN/@REFERENCE,'|',REFERENCES/TIPO_GAV/@REFERENCE,'|',REFERENCES/TIPO_LAT/@REFERENCE,'|',REFERENCES/TIPO_PRAT/@REFERENCE,'|',REFERENCES/TIP_ON/@REFERENCE,'|',REFERENCES/TIP_ON_POR/@REFERENCE,'|',REFERENCES/VOLUME/@REFERENCE,'|',substring(@UNIQUEID,1,string-length(@UNIQUEID)*number(boolean(REFERENCES/*[not(self::ACAB or self::ACABAMENTO or self::ALTURA or self::ALTURA_FITA or self::ALT_PES or self::ALT_PORTA or self::ATRIB_DESC or self::BORDA or self::CODE or self::COMPLETE or self::COR or self::CORRE or self::DESC or self::DFIX or self::DFIX_ACAB or self::DIAMETRO or self::DOB or self::DOBRADICA or self::EMBUTIDA or self::ESPESSURA_FITA or self::EXTRA or self::FERRAGEM or self::FORMATO or self::GRUPO or self::ITEM_BASE or self::LADO or self::LARGURA or self::MAT or self::MATERIAL or self::MATERIAL_POR or self::MAXDEPTH or self::MAXWIDTH or self::MODEL or self::MODELO or self::ORIENTACAO or self::PAR or self::PESO_PORTA or self::PROFUNDIDADE or self::TAMANHO or self::TAMPO or self::TEM_PARCEIRO or self::THICKNESS or self::TIPO or self::TIPO_BASE or self::TIPO_DIV or self::TIPO_FITA or self::TIPO_FUN or self::TIPO_GAV or self::TIPO_LAT or self::TIPO_PRAT or self::TIP_ON or self::TIP_ON_POR or self::VOLUME)] or SHAPE/*)))))[1])]" mode="normalizeItem"/>
            </ITEMS>
          </CATEGORY>
        </xsl:for-each>
      </CATEGORIES>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="ITEM" mode="normalizeItem">
    <xsl:variable name="members" select="key('sameItem',concat(generate-id(ancestor::AMBIENT[1]),'|',@ID,'|',@REFERENCE,'|',@RULE,'|',@UNIT,'|',@WIDTH,'|',@HEIGHT,'|',@DEPTH,'|',@COMPONENT,'|',@DESCRIPTION,'|',@INVERTED,'|',@PLATECUTTINGROTATE,'|',@FAMILY,'|',@GROUP,'|',@OBSERVATIONS,'|',REFERENCES/ACAB/@REFERENCE,'|',REFERENCES/ACABAMENTO/@REFERENCE,'|',REFERENCES/ALTURA/@REFERENCE,'|',REFERENCES/ALTURA_FITA/@REFERENCE,'|',REFERENCES/ALT_PES/@REFERENCE,'|',REFERENCES/ALT_PORTA/@REFERENCE,'|',REFERENCES/ATRIB_DESC/@REFERENCE,'|',REFERENCES/BORDA/@REFERENCE,'|',REFERENCES/CODE/@REFERENCE,'|',REFERENCES/COMPLETE/@REFERENCE,'|',REFERENCES/COR/@REFERENCE,'|',REFERENCES/CORRE/@REFERENCE,'|',REFERENCES/DESC/@REFERENCE,'|',REFERENCES/DFIX/@REFERENCE,'|',REFERENCES/DFIX_ACAB/@REFERENCE,'|',REFERENCES/DIAMETRO/@REFERENCE,'|',REFERENCES/DOB/@REFERENCE,'|',REFERENCES/DOBRADICA/@REFERENCE,'|',REFERENCES/EMBUTIDA/@REFERENCE,'|',REFERENCES/ESPESSURA_FITA/@REFERENCE,'|',REFERENCES/EXTRA/@REFERENCE,'|',REFERENCES/FERRAGEM/@REFERENCE,'|',REFERENCES/FORMATO/@REFERENCE,'|',REFERENCES/GRUPO/@REFERENCE,'|',REFERENCES/ITEM_BASE/@REFERENCE,'|',REFERENCES/LADO/@REFERENCE,'|',REFERENCES/LARGURA/@REFERENCE,'|',REFERENCES/MAT/@REFERENCE,'|',REFERENCES/MATERIAL/@REFERENCE,'|',REFERENCES/MATERIAL_POR/@REFERENCE,'|',REFERENCES/MAXDEPTH/@REFERENCE,'|',REFERENCES/MAXWIDTH/@REFERENCE,'|',REFERENCES/MODEL/@REFERENCE,'|',REFERENCES/MODELO/@REFERENCE,'|',REFERENCES/ORIENTACAO/@REFERENCE,'|',REFERENCES/PAR/@REFERENCE,'|',REFERENCES/PESO_PORTA/@REFERENCE,'|',REFERENCES/PROFUNDIDADE/@REFERENCE,'|',REFERENCES/TAMANHO/@REFERENCE,'|',REFERENCES/TAMPO/@REFERENCE,'|',REFERENCES/TEM_PARCEIRO/@REFERENCE,'|',REFERENCES/THICKNESS/@REFERENCE,'|',REFERENCES/TIPO/@REFERENCE,'|',REFERENCES/TIPO_BASE/@REFERENCE,'|',REFERENCES/TIPO_DIV/@REFERENCE,'|',REFERENCES/TIPO_FITA/@REFERENCE,'|',REFERENCES/TIPO_FUN/@REFERENCE,'|',REFERENCES/TIPO_GAV/@REFERENCE,'|',REFERENCES/TIPO_LAT/@REFERENCE,'|',REFERENCES/TIPO_PRAT/@REFERENCE,'|',REFERENCES/TIP_ON/@REFERENCE,'|',REFERENCES/TIP_ON_POR/@REFERENCE,'|',REFERENCES/VOLUME/@REFERENCE,'|',substring(@UNIQUEID,1,string-length(@UNIQUEID)*number(boolean(REFERENCES/*[not(self::ACAB or self::ACABAMENTO or self::ALTURA or self::ALTURA_FITA or self::ALT_PES or self::ALT_PORTA or self::ATRIB_DESC or self::BORDA or self::CODE or self::COMPLETE or self::COR or self::CORRE or self::DESC or self::DFIX or self::DFIX_ACAB or self::DIAMETRO or self::DOB or self::DOBRADICA or self::EMBUTIDA or self::ESPESSURA_FITA or self::EXTRA or self::FERRAGEM or self::FORMATO or self::GRUPO or self::ITEM_BASE or self::LADO or self::LARGURA or self::MAT or self::MATERIAL or self::MATERIAL_POR or self::MAXDEPTH or self::MAXWIDTH or self::MODEL or self::MODELO or self::ORIENTACAO or self::PAR or self::PESO_PORTA or self::PROFUNDIDADE or self::TAMANHO or self::TAMPO or self::TEM_PARCEIRO or self::THICKNESS or self::TIPO or self::TIPO_BASE or self::TIPO_DIV or self::TIPO_FITA or self::TIPO_FUN or self::TIPO_GAV or self::TIPO_LAT or self::TIPO_PRAT or self::TIP_ON or self::TIP_ON_POR or self::VOLUME)] or SHAPE/*)))))"/>
    <xsl:variable name="reps" select="sum($members/@REPETITION)"/>
    <xsl:variable name="total">
      <xsl:call-template name="sumQuantity">
        <xsl:with-param name="nodes" select="$members"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:copy>
      <xsl:copy-of select="@*[name()!='REPETITION' and name()!='QUANTITY' and name()!='UNIQUEPARENTID']"/>
      <xsl:attribute name="UNIQUEPARENTID">-2</xsl:attribute>
      <xsl:attribute name="REPETITION">
        <xsl:choose>
          <xsl:when test="@UNIT='UN'">1</xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="$reps"/>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:attribute>
      <xsl:attribute name="QUANTITY">
        <xsl:choose>
          <xsl:when test="@UNIT='UN'">
            <xsl:value-of select="number($total)"/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="number($total) div $reps"/>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:attribute>
      <xsl:copy-of select="node()[not(self::ITEMS)]"/>
    <COSTCOMPONENTS><xsl:for-each select="$members/ITEMS/ITEM[@STRUCTURE='Y']"><COMPONENT><xsl:copy-of select="@*|node()"/></COMPONENT></xsl:for-each></COSTCOMPONENTS></xsl:copy>
  </xsl:template>
  <xsl:template name="sumQuantity">
    <xsl:param name="nodes"/>
    <xsl:param name="acc" select="0"/>
    <xsl:choose>
      <xsl:when test="$nodes">
        <xsl:call-template name="sumQuantity">
          <xsl:with-param name="nodes" select="$nodes[position()&gt;1]"/>
          <xsl:with-param name="acc" select="$acc+number($nodes[1]/@QUANTITY)*number($nodes[1]/@REPETITION)"/>
        </xsl:call-template>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$acc"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>
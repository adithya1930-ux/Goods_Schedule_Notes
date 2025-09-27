<#escape x as x?xml>
<fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format">
  <fo:layout-master-set>
    <fo:simple-page-master master-name="A4" page-height="29.7cm" page-width="21cm" margin="1cm">
      <fo:region-body/>
    </fo:simple-page-master>
  </fo:layout-master-set>

  <fo:page-sequence master-reference="A4">
    <fo:flow flow-name="xsl-region-body">

      <!-- HEADER -->
      <fo:block>
        <#include "component://custompdf/template/ReportHeader.ftl"/>
      </fo:block>

      <!-- ORDER DETAILS -->
      <fo:block space-before="0.3in">
        <#include "component://custompdf/template/ReportDetails.ftl"/>
      </fo:block>

      <!-- FOOTER -->
      <fo:block break-after="page">
        <#include "component://custompdf/template/ReportFooter.ftl"/>
      </fo:block>

    </fo:flow>
  </fo:page-sequence>
</fo:root>
</#escape>

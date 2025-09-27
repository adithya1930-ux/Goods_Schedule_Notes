<#escape x as x?xml>
<fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format">

  <fo:layout-master-set>
    <fo:simple-page-master master-name="main"
                           page-height="29.7cm" page-width="21cm"
                           margin="1cm">
      <fo:region-body margin-top="3cm" margin-bottom="2cm"/>
      <fo:region-before extent="3cm"/>
      <fo:region-after extent="1cm"/>
    </fo:simple-page-master>
  </fo:layout-master-set>

  <fo:page-sequence master-reference="main">

    <!-- Header -->
    <fo:static-content flow-name="xsl-region-before">
      <fo:table table-layout="fixed" width="100%">
        <fo:table-column column-width="3cm"/>
        <fo:table-column column-width="*"/>
        <fo:table-body>
          <fo:table-row>
            <fo:table-cell>
              <fo:block>
                <fo:external-graphic src="url('component://yourcomponent/webapp/images/logo.png')"
                                     content-width="3cm"/>
              </fo:block>
            </fo:table-cell>
            <fo:table-cell>
              <fo:block font-size="11pt" font-weight="bold">IEIPL</fo:block>
              <fo:block>107A, 5th Street, Sector 1</fo:block>
              <fo:block>Sidco Industrial Estate, Ambattur</fo:block>
              <fo:block>Chennai, IN-TN 600028, India</fo:block>
              <fo:block>GSTIN: 27AAACT2727Q1ZW</fo:block>
              <fo:block>Email: uma@iyappanengg.com</fo:block>
            </fo:table-cell>
          </fo:table-row>
        </fo:table-body>
      </fo:table>
      <fo:block text-align="center" font-size="12pt" font-weight="bold" space-before="5pt">SALES ORDER</fo:block>
    </fo:static-content>

    <!-- Footer -->
    <fo:static-content flow-name="xsl-region-after">
      <fo:block text-align="center" font-size="8pt">
        Page <fo:page-number/> of <fo:page-number-citation ref-id="last-page"/>
      </fo:block>
    </fo:static-content>

    <!-- Body -->
    <fo:flow flow-name="xsl-region-body">

      <!-- Order header details -->
      <fo:table table-layout="fixed" width="100%" border="0.5pt solid black" border-collapse="collapse">
        <fo:table-column column-width="4cm"/>
        <fo:table-column column-width="4cm"/>
        <fo:table-column column-width="4cm"/>
        <fo:table-column column-width="4cm"/>
        <fo:table-body>
          <fo:table-row>
            <fo:table-cell padding="2pt"><fo:block>Customer PO No:</fo:block></fo:table-cell>
            <fo:table-cell padding="2pt"><fo:block>${orderHeader.custPoNumber!?xml!""}</fo:block></fo:table-cell>
            <fo:table-cell padding="2pt"><fo:block>Customer PO Date:</fo:block></fo:table-cell>
            <fo:table-cell padding="2pt"><fo:block>${orderHeader.custPoDate!?xml!""}</fo:block></fo:table-cell>
          </fo:table-row>
          <fo:table-row>
            <fo:table-cell padding="2pt"><fo:block>Sales Order No:</fo:block></fo:table-cell>
            <fo:table-cell padding="2pt"><fo:block>${orderHeader.orderId!?xml!""}</fo:block></fo:table-cell>
            <fo:table-cell padding="2pt"><fo:block>Sales Order Date:</fo:block></fo:table-cell>
            <fo:table-cell padding="2pt"><fo:block>${orderHeader.orderDate!?xml!""}</fo:block></fo:table-cell>
          </fo:table-row>
        </fo:table-body>
      </fo:table>

      <!-- Consignee -->
      <fo:block space-before="10pt" font-weight="bold">Consignee & Bill To:</fo:block>
      <fo:block>${shipToCustomer.partyName!?xml!""}</fo:block>
      <fo:block>${shipToCustomer.address1!?xml!""}</fo:block>
      <fo:block>${shipToCustomer.city!?xml!""}, ${shipToCustomer.stateProvinceGeoId!?xml!""}</fo:block>
      <fo:block>GST NO: ${shipToCustomer.gstNo!?xml!""}</fo:block>

      <!-- Items -->
      <fo:block space-before="10pt" font-weight="bold">Items:</fo:block>
      <fo:table table-layout="fixed" width="100%" border="0.5pt solid black" border-collapse="collapse">
        <fo:table-column column-width="2cm"/>
        <fo:table-column column-width="6cm"/>
        <fo:table-column column-width="2cm"/>
        <fo:table-column column-width="3cm"/>
        <fo:table-column column-width="3cm"/>
        <fo:table-body>
          <fo:table-row>
            <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>Sl. No</fo:block></fo:table-cell>
            <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>Description</fo:block></fo:table-cell>
            <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>Qty</fo:block></fo:table-cell>
            <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>Unit Price</fo:block></fo:table-cell>
            <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>Subtotal</fo:block></fo:table-cell>
          </fo:table-row>

          <#if orderItems?has_content>
            <#list orderItems as item>
              <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>${item_index + 1}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>${item.itemDescription!?xml!""}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block>${item.quantity!?xml!""}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block><@ofbizCurrency amount=item.unitPrice isoCode=orderHeader.currencyUomId/></fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="2pt"><fo:block><@ofbizCurrency amount=item.unitPrice*item.quantity isoCode=orderHeader.currencyUomId/></fo:block></fo:table-cell>
              </fo:table-row>
            </#list>
          <#else>
            <fo:table-row>
              <fo:table-cell number-columns-spanned="5" border="0.5pt solid black" padding="2pt">
                <fo:block>No items found</fo:block>
              </fo:table-cell>
            </fo:table-row>
          </#if>
        </fo:table-body>
      </fo:table>

      <!-- Totals -->
      <fo:block space-before="10pt" text-align="right" font-weight="bold">
        Total: <@ofbizCurrency amount=orderHeader.grandTotal?default(0) isoCode=orderHeader.currencyUomId/>
      </fo:block>

      <fo:block id="last-page"/>
    </fo:flow>
  </fo:page-sequence>
</fo:root>
</#escape>

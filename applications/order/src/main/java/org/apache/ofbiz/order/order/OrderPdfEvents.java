package org.apache.ofbiz.order.order;

import java.io.*;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpServletRequest;

import org.apache.ofbiz.base.util.Debug;
import org.apache.ofbiz.entity.Delegator;
import org.apache.fop.apps.Fop;
import org.apache.fop.apps.FopFactory;
import org.apache.fop.apps.MimeConstants;

import javax.xml.transform.TransformerFactory;
import javax.xml.transform.Transformer;
import javax.xml.transform.stream.StreamSource;
import javax.xml.transform.sax.SAXResult;

import freemarker.template.Configuration;
import freemarker.template.Template;
import freemarker.template.TemplateExceptionHandler;
import freemarker.template.Version;

import java.util.Map;
import java.util.HashMap;

public class OrderPdfEvents {

    public static String generateCustomSalesOrderPdf(HttpServletRequest request, HttpServletResponse response) {
        final String module = OrderPdfEvents.class.getName();
        String orderId = request.getParameter("orderId");
        Delegator delegator = (Delegator) request.getAttribute("delegator");

        ByteArrayOutputStream pdfBuffer = new ByteArrayOutputStream(); // temp buffer

        try {
            // -------------------------
            // 1️⃣ FreeMarker Template
            // -------------------------
            Configuration cfg = new Configuration(new Version("2.3.31"));
            cfg.setDirectoryForTemplateLoading(new File("C:/Pangun/ofbiz-framework/applications/order/custompdf/template"));
            cfg.setDefaultEncoding("UTF-8");
            cfg.setTemplateExceptionHandler(TemplateExceptionHandler.RETHROW_HANDLER);

           Template template = cfg.getTemplate("CustomSalesOrder.fo.ftl");

            // Example data model (replace with actual OFBiz data)
            Map<String, Object> dataModel = new HashMap<>();
            dataModel.put("orderId", orderId);

            StringWriter foWriter = new StringWriter();
            template.process(dataModel, foWriter);

            // -------------------------
            // 2️⃣ FOP Setup
            // -------------------------
            FopFactory fopFactory = FopFactory.newInstance(new File(".").toURI());
            Fop fop = fopFactory.newFop(MimeConstants.MIME_PDF, pdfBuffer);

            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer(); // identity
            SAXResult res = new SAXResult(fop.getDefaultHandler());

            transformer.transform(new StreamSource(new StringReader(foWriter.toString())), res);

            // -------------------------
            // 3️⃣ Send PDF to Browser
            // -------------------------
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "inline; filename=" + orderId + "-CustomSalesOrder.pdf");
            response.setContentLength(pdfBuffer.size());

            OutputStream out = response.getOutputStream();
            pdfBuffer.writeTo(out);
            out.flush();
            out.close();

            return "success";

        } catch (Exception e) {
            Debug.logError(e, "Error generating custom PDF", module);

            try {
                response.reset(); // clear any partial output
                response.setContentType("text/plain");
                PrintWriter writer = response.getWriter();
                writer.write("PDF generation failed: " + e.getMessage());
                writer.flush();
                writer.close();
            } catch (IOException ioEx) {
                Debug.logError(ioEx, "Error writing error message", module);
            }

            return "error";
        }
    }
}

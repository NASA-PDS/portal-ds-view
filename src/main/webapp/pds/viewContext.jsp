<%@ page language="java" session="false" isErrorPage="false"
         import="java.net.URLEncoder, java.util.regex.Matcher, java.util.regex.Pattern" %><%!
   private static final String PORTAL_URL = "https://pds.mcp.nasa.gov";

   // urn:nasa:pds:context:<type>:<name>[::<version>]
   private static final Pattern CONTEXT_LID =
         Pattern.compile("^urn:nasa:pds:context:([a-z_]+):([A-Za-z0-9._\\-]+)(?:::[0-9.]+)?$");

   private static String portalSection(String type) {
      switch (type) {
         case "target":
            return "targets";
         case "investigation":
         case "mission":
            return "investigations";
         case "instrument":
            return "instruments";
         case "telescope":
            return "telescopes";
         case "facility":
            return "facilities";
         default:
            return null;
      }
   }
%><%
   // Context pages are served by the new PDS website. The identifier is validated against a strict
   // pattern and only ever used as an encoded path segment on a fixed host.
   String target = PORTAL_URL + "/search";
   String identifier = request.getParameter("identifier");
   if (identifier != null) {
      Matcher m = CONTEXT_LID.matcher(identifier.trim());
      if (m.matches()) {
         String section = portalSection(m.group(1));
         if (section != null) {
            String lid = "urn:nasa:pds:context:" + m.group(1) + ":" + m.group(2);
            target = PORTAL_URL + "/" + section + "/" + URLEncoder.encode(lid, "UTF-8");
         }
      }
   }
   response.setStatus(HttpServletResponse.SC_FOUND);
   response.setHeader("Location", target);
%>

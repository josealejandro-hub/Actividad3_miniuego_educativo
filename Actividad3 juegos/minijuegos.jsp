<%@ page import="java.util.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    // Paso 1: pedir cantidad
    String paso = request.getParameter("paso");
    if (paso == null) paso = "1";

    // Variables
    int cantidad = 0;
    int[] notas = null;

%>

<html>
<head>
    <title>Notas JSP</title>
</head>
<body>

<% if (paso.equals("1")) { %>

    <h2>Ingresar cantidad de puntajes</h2>
    <form method="post">
        <label>Cantidad (5 - 15):</label>
        <input type="number" name="cantidad" min="5" max="15" required>
        <input type="hidden" name="paso" value="2">
        <button type="submit">Continuar</button>
    </form>

<% } else if (paso.equals("2")) { %>

    <%
        cantidad = Integer.parseInt(request.getParameter("cantidad"));
    %>

    <h2>Ingresar los <%= cantidad %> puntajes (0 - 100)</h2>

    <form method="post">
        <% for (int i = 0; i < cantidad; i++) { %>
            <label>Puntaje <%= (i+1) %>:</label>
            <input type="number" name="nota<%=i%>" min="0" max="100" required><br>
        <% } %>

        <input type="hidden" name="cantidad" value="<%= cantidad %>">
        <input type="hidden" name="paso" value="3">
        <button type="submit">Guardar y continuar</button>
    </form>

<% } else if (paso.equals("3")) {

        cantidad = Integer.parseInt(request.getParameter("cantidad"));
        notas = new int[cantidad];

        for (int i = 0; i < cantidad; i++) {
            notas[i] = Integer.parseInt(request.getParameter("nota"+i));
        }

        session.setAttribute("notas", notas);
        session.setAttribute("cantidad", cantidad);

%>

    <h2>Menú</h2>
    <form method="post">
        <button name="paso" value="4">Ver todos los puntajes</button>
        <button name="paso" value="5">Ver aprobados (≥ 60)</button>
        <button name="paso" value="6">Ver reprobados (&lt; 60)</button>
        <button name="paso" value="7">Ver estadísticas</button>
    </form>

<% } else {

    notas = (int[]) session.getAttribute("notas");
    cantidad = (Integer) session.getAttribute("cantidad");

    int suma = 0;
    int mayor = notas[0];
    int menor = notas[0];
    int cont90 = 0;

    for (int n : notas) {
        suma += n;
        if (n > mayor) mayor = n;
        if (n < menor) menor = n;
        if (n >= 90) cont90++;
    }

    double prom = (double) suma / cantidad;
%>

    <h2>Resultados</h2>

    <% if (paso.equals("4")) { %>

        <h3>Todos los puntajes</h3>
        <ul>
        <% for (int n : notas) { %>
            <li><%= n %></li>
        <% } %>
        </ul>

    <% } else if (paso.equals("5")) { %>

        <h3>Aprobados (≥ 60)</h3>
        <ul>
        <% for (int n : notas) if (n >= 60) { %>
            <li><%= n %></li>
        <% } %>
        </ul>

    <% } else if (paso.equals("6")) { %>

        <h3>Reprobados (&lt; 60)</h3>
        <ul>
        <% for (int n : notas) if (n < 60) { %>
            <li><%= n %></li>
        <% } %>
        </ul>

    <% } else if (paso.equals("7")) { %>

        <h3>Estadísticas</h3>
        <p>Mayor: <%= mayor %></p>
        <p>Menor: <%= menor %></p>
        <p>Promedio: <%= prom %></p>
        <p>Puntajes ≥ 90: <%= cont90 %></p>

    <% } %>

    <br>
    <form method="post">
        <button name="paso" value="3">Volver al menú</button>
    </form>

<% } %>

</body>
</html>

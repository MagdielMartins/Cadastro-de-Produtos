<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Produto"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consulta de Produtos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3>Consulta de Produtos</h3>
        <a href="ServletProdutoFC?acao=formIncluir" class="btn btn-primary">
            Novo Produto
        </a>
    </div>

    <div class="table-responsive">
        <table class="table table-bordered table-striped table-hover shadow">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nome</th>
                    <th>Quantidade</th>
                    <th>Preço</th>
                    <th>Alterar</th>
                    <th>Excluir</th>
                </tr>
            </thead>
            <tbody>

<%
    List<Produto> lista = (List<Produto>) request.getAttribute("lista");

    if (lista != null && !lista.isEmpty()) {
        for (Produto p : lista) {
%>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getNome() %></td>
                    <td><%= p.getQuantidade() %></td>
                    <td>R$ <%= p.getPrecoVenda() %></td>

                    <td>
                        <a href="ServletProdutoFC?acao=formAlterar&id=<%= p.getId() %>"
                           class="btn btn-warning btn-sm">
                            Alterar
                        </a>
                    </td>

                    <td>
                        <a href="ServletProdutoFC?acao=excluir&id=<%= p.getId() %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Deseja realmente excluir este produto?');">
                            Excluir
                        </a>
                    </td>
                </tr>
<%
        }
    } else {
%>
                <tr>
                    <td colspan="6" class="text-center text-muted">
                        Nenhum produto cadastrado.
                    </td>
                </tr>
<%
    }
%>

            </tbody>
        </table>
    </div>

</div>

</body>
</html>

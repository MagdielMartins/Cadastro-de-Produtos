<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Produto"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastro de Produto</title>

    <!-- BOOTSTRAP 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-header bg-primary text-white text-center">
                    <h4>Cadastro de Produto</h4>
                </div>
                <div class="card-body">

<%
    Produto p = (Produto) request.getAttribute("produto");

    String acao = "incluir";
    Integer id = null;
    String nome = "";
    int quantidade = 0;
    Float precoVenda = 0f;

    if (p != null) {
        acao = "alterar";
        id = p.getId();
        nome = p.getNome();
        quantidade = p.getQuantidade();
        precoVenda = p.getPrecoVenda();
    }
%>

<form action="ServletProdutoFC" method="post">

    <input type="hidden" name="acao" value="<%= acao %>">
    <input type="hidden" name="id" value="<%= id != null ? id : "" %>">

    <div class="mb-3">
        <label class="form-label">Nome do Produto</label>
        <input type="text" name="nome" class="form-control"
               value="<%= nome %>" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Quantidade</label>
        <input type="number" name="quantidade" class="form-control"
               value="<%= quantidade %>" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Preço de Venda</label>
        <input type="number" step="0.01" name="precoVenda" class="form-control"
               value="<%= precoVenda %>" required>
    </div>

    <div class="d-grid gap-2">
        <button type="submit" 
                class="btn <%= acao.equals("alterar") ? "btn-warning" : "btn-success" %>">
            <%= acao.equals("alterar") ? "Alterar Produto" : "Salvar Produto" %>
        </button>

        <a href="ServletProdutoFC?acao=listar" class="btn btn-secondary">
            Voltar para Lista
        </a>
    </div>

</form>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>


package controle;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import modelo.Produto;

@WebServlet(name = "ServletProdutoFC", urlPatterns = {"/ServletProdutoFC"})
public class ServletProdutoFC extends HttpServlet {

    @EJB
    private ProdutoFacade produtoFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");
        String destino = "ProdutoLista.jsp";

        if (acao == null || acao.equals("listar")) {
            List<Produto> lista = produtoFacade.findAll();
            request.setAttribute("lista", lista);
            destino = "ProdutoLista.jsp";
        }

        else if (acao.equals("formIncluir")) {
            destino = "ProdutoDados.jsp";
        }

        else if (acao.equals("formAlterar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Produto p = produtoFacade.find(id);
            request.setAttribute("produto", p);
            destino = "ProdutoDados.jsp";
        }

        else if (acao.equals("excluir")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Produto p = produtoFacade.find(id);
            produtoFacade.remove(p);

            List<Produto> lista = produtoFacade.findAll();
            request.setAttribute("lista", lista);
            destino = "ProdutoLista.jsp";
        }

        request.getRequestDispatcher(destino).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");
        String nome = request.getParameter("nome");
        int quantidade = Integer.parseInt(request.getParameter("quantidade"));
        float precoVenda = Float.parseFloat(request.getParameter("precoVenda"));

        if (acao.equals("incluir")) {
            Produto p = new Produto();
            p.setNome(nome);
            p.setQuantidade(quantidade);
            p.setPrecoVenda(precoVenda);
            produtoFacade.create(p);
        }

        else if (acao.equals("alterar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Produto p = produtoFacade.find(id);
            p.setNome(nome);
            p.setQuantidade(quantidade);
            p.setPrecoVenda(precoVenda);
            produtoFacade.edit(p);
        }

        List<Produto> lista = produtoFacade.findAll();
        request.setAttribute("lista", lista);
        request.getRequestDispatcher("ProdutoLista.jsp").forward(request, response);
    }
}


package controle;

import jakarta.ejb.EJB;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import modelo.Produto;

@WebServlet(name = "ListarProdutoServlet", urlPatterns = {"/listar"})
public class ListarProdutoServlet extends HttpServlet {

    @EJB
    private ProdutoFacade produtoFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Produto> lista = produtoFacade.findAll();
        request.setAttribute("produtos", lista);

        RequestDispatcher rd = request.getRequestDispatcher("listar.jsp");
        rd.forward(request, response);
    }
}

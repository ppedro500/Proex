package controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.DAO;
import model.JavaBeans;

@WebServlet(urlPatterns = { "/Controller", "/main", "/insert", "/inicio", "/menu", "/adicionar", "/pontos","/pescarias","/equipamentos" })
public class Controller extends HttpServlet {
	private static final long serialVersionUID = 1L;

	DAO dao = new DAO();
	JavaBeans contato = new JavaBeans();

	public Controller() {
		super();

	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getServletPath();
		System.out.println(action);

		if (action.equals("/main")) {
			contatos(request, response);
		} else if (action.equals("/adicionar")) {
			novoCadastro(request, response);
		} else if (action.equals("/menu")) {
			menu(request, response);
		} else if (action.equals("/insert")) {
			novoCadastro(request, response);
		} else if (action.equals("/inicio")) {
			response.sendRedirect("inicio.html");
		} else if (action.equals("/pontos")) {
			response.sendRedirect("pontoPesca.jsp");
		
		} else if (action.equals("/equipamentos")) {
			response.sendRedirect("equipamentos.jsp");
		
		} else if (action.equals("/pescarias")) {
			response.sendRedirect("registrarPescaria.jsp");
		}
	
	    	

		// else {
		// response.sendRedirect("inicio.html");
		// }
	}

	protected void contatos(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		ArrayList<JavaBeans> lista = dao.listarUsuarios();
		request.setAttribute("contatos", lista);
		RequestDispatcher rd = request.getRequestDispatcher("cadastro.jsp");
		rd.forward(request, response);
	}

	protected void inicio(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.sendRedirect("inicio.html");

	}

	protected void menu(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.sendRedirect("menu.jsp");

	}

	protected void novoCadastro(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		System.out.println(request.getParameter("nome"));
		System.out.println(request.getParameter("fone"));
		System.out.println(request.getParameter("email"));
		System.out.println(request.getParameter("senha"));

		contato.setNome(request.getParameter("nome"));
		contato.setFone(request.getParameter("fone"));
		contato.setEmail(request.getParameter("email"));
		contato.setSenha(request.getParameter("senha"));

		dao.inseirdados(contato);
		response.sendRedirect("main");

	}
}

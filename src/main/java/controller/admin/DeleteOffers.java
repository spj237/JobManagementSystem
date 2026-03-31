package controller.admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.admin.OfferDAO;
import model.candidate.Candidate;

/**
 * Servlet implementation class DeleteOffers
 */
@WebServlet("/deleteOffers")
public class DeleteOffers extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public DeleteOffers() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = request.getSession(false);
		Candidate user = (Candidate) session.getAttribute("user");
		String admin = (String) session.getAttribute("admin");
		if (admin != null) {
			String idVal = request.getParameter("id");
			System.out.print("encore null");
			System.out.print(idVal);
			int id = 0;
			try {
				id = Integer.parseInt(idVal);
				OfferDAO.deleteOffers(id);
				System.out.print("deleted");
				response.getWriter().write("deleted");
			} catch (Exception e) {
				System.out.print(e.getMessage());
			}
		}

	}
}

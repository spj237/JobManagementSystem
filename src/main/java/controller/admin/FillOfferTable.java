package controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.admin.Offer;
import model.admin.OfferDAO;
import model.candidate.Candidate;

/**
 * Servlet implementation class FillOfferTable
 */
@WebServlet(urlPatterns = "/fillOfferTable", loadOnStartup = 1)
public class FillOfferTable extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public FillOfferTable() {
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
		HttpSession session = request.getSession(false);
		Candidate user = (Candidate) session.getAttribute("user");
		String admin = (String) session.getAttribute("admin");
		if (admin != null) {
			List<Offer> offer = OfferDAO.selectAllOffers();
//        System.out.print(offer.toString());
			request.setAttribute("listOffers", offer);
			request.getRequestDispatcher("fillAppTable").forward(request, response);
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}

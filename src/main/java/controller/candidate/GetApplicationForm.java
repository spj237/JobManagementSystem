package controller.candidate;

import java.io.IOException;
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
 * Servlet implementation class GetApplicationForm
 */
@WebServlet("/getApplicationForm")
public class GetApplicationForm extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public GetApplicationForm() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		Candidate user = (Candidate) session.getAttribute("user");
		
		if (user != null) {
			// TODO Auto-generated method stub
			String idOf = request.getParameter("offerId");
			int id = Integer.parseInt(idOf);

			Offer offer = OfferDAO.selectAnOffer(id);

			String offerTitle = offer.getTitle();
			request.getRequestDispatcher(
					"WEB-INF/view/candidates/applicationform.jsp?offerId=" + id + "&offerTitle=" + offerTitle)
					.forward(request, response);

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

package controller.admin;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import java.time.LocalDate;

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
 * Servlet implementation class UpdateOffers
 */
@WebServlet("/updateOffers")
public class UpdateOffers extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UpdateOffers() {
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
			String source = request.getParameter("source");
			if ("jsupdt".equals(source)) {
				int id = 0;
				Offer offer = null;
				try {
					id = Integer.parseInt(idVal);

					offer = OfferDAO.selectAnOffer(id);
					response.setContentType("application/json");
					PrintWriter out = response.getWriter();
					out.print("{");
					out.print("\"id\":\"" + offer.getId() + "\",");
					out.print("\"title\":\"" + offer.getTitle() + "\",");
					out.print("\"description\":\"" + offer.getDescription() + "\",");
					out.print("\"publishedDate\":\"" + offer.getPublishedDate() + "\",");
					out.print("\"image\":\"" + offer.getImage() + "\"");
					out.print("}");
					out.flush();
				} catch (Exception e) {
					System.out.print(e.getMessage());
				}

			} else if ("jsrealupdt".equals(source)) {
				int id = 0;
				String title = request.getParameter("title2");
				String description = request.getParameter("description2");
				String date = request.getParameter("publishedDate2");
				String image = request.getParameter("image2");
				LocalDate localDate = LocalDate.parse(date);
				Date sqlDate = Date.valueOf(localDate);
				Offer offer = null;
				try {
					id = Integer.parseInt(idVal);
					offer = new Offer(title, description, sqlDate, image);

					OfferDAO.updateOffers(id, offer);
					response.getWriter().write("updatedd");
				} catch (Exception e) {
					System.out.print(e.getMessage());
				}
			}

		}

	}
}

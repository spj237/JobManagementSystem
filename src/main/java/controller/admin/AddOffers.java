package controller.admin;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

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
 * Servlet implementation class AddOffers
 */
@WebServlet("/addOffers")
public class AddOffers extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public AddOffers() {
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
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = request.getSession(false);
		Candidate user = (Candidate) session.getAttribute("user");
		String admin = (String) session.getAttribute("admin");
		if (admin != null) {
			String title = request.getParameter("title");
			String description = request.getParameter("description");
			String date = request.getParameter("publishedDate");
			String imagePath = request.getParameter("image");
			if (title.isBlank()) {
				request.setAttribute("titleError", "*obligation");
				request.getRequestDispatcher("WEB-INF/view/admin/dashboard.jsp");
				return;
			} else if (description.isBlank()) {
				description = " ";
			} else if (imagePath == null || imagePath.isBlank()) {
				imagePath = " ";
			}
			SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
			Date utilDate = null;
			try {
				utilDate = format.parse(date);
			} catch (ParseException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			java.sql.Date sqlDate = new java.sql.Date(utilDate.getTime());
			Offer offer = new Offer(title, description, sqlDate, imagePath);
			OfferDAO.addOffers(offer);
		}

//		request.setAttribute("added", "added");
//		request.getRequestDispatcher("view/admin/dashboard.jsp").forward(request, response);
	}

}

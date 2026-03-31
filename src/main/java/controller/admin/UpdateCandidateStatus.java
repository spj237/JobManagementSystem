package controller.admin;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.candidate.Candidate;
import model.candidate.CandidateDAO;
import model.admin.ApplicationDAO;
import model.admin.Applications;
import model.admin.Offer;
import model.admin.OfferDAO;

/**
 * Servlet implementation class UpdateCandidateStatus
 */
@WebServlet("/updateCandidateStatus")
public class UpdateCandidateStatus extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UpdateCandidateStatus() {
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
			if ("jsupdtApp".equals(source)) {
				int id = 0;
				Offer offer = null;
				try {
					id = Integer.parseInt(idVal);
					Applications application = ApplicationDAO.selectAnApplications(id);
//                 Map<Integer,Candidate> CdMap=new HashMap<>();
//                 Map<Integer,Candidate> ofMap=new HashMap<>();
					response.setContentType("application/json");
					PrintWriter out = response.getWriter();

					out.print("{");
					out.print("\"id\":\"" + application.getId() + "\",");
					out.print("\"name\":\"" + CandidateDAO.selectACandidate(application.getCandidateId()).getName()
							+ "\",");
					out.print("\"email\":\"" + CandidateDAO.selectACandidate(application.getCandidateId()).getEmail()
							+ "\",");
					out.print(
							"\"offerTitle\":\"" + OfferDAO.selectAnOffer(application.getOfferId()).getTitle() + "\",");
					out.print("\"applicationDate\":\"" + application.getApplicationDate() + "\",");
					out.print("\"cvUrl\":\"" + application.getCvUrl() + "\",");
					out.print("\"status\":\"" + application.getStatus() + "\"");
					out.print("}");
					out.flush();
				} catch (Exception e) {
					System.out.print(e.getMessage());
				}

			} else if ("jsrealupdtapp".equals(source)) {
				int id = 0;
				String status = request.getParameter("status");

				try {
					id = Integer.parseInt(idVal);
					ApplicationDAO.updateStatus(id, status);
					response.getWriter().write("updatedd stat");
				} catch (Exception e) {
					System.out.print(e.getMessage());
				}
			}

		}

	}
}

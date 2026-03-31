package controller.admin;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.admin.ApplicationDAO;
import model.admin.Applications;
import model.admin.Offer;
import model.admin.OfferDAO;
import model.candidate.Candidate;
import model.candidate.CandidateDAO;

/**
 * Servlet implementation class FillAppTable
 */
@WebServlet("/fillAppTable")
public class FillAppTable extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public FillAppTable() {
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
		String admin = (String) session.getAttribute("admin");
		if (admin != null) {
			List<Applications> applications = ApplicationDAO.selectAllApplications();
			List<Applications> topApplications = ApplicationDAO.selectAllTopApplications();
			List<Applications> mostRecentApplications = ApplicationDAO.mostRecentApplications();
			List<Applications> pendingApplications = ApplicationDAO.pendingApplications();
			List<Applications> employed = ApplicationDAO.employed();
			List<Candidate> listAccounts = CandidateDAO.selectAllCandidate();
			Map<Integer, Offer> offersMap = new HashMap<>();
			for (Applications app : applications) {
				int appId = app.getOfferId();
				offersMap.put(appId, OfferDAO.selectAnOffer(appId));
			}

			Map<Integer, Candidate> candidatesMap = new HashMap<>();
			for (Applications app : applications) {
				int appId = app.getCandidateId();
				candidatesMap.put(appId, CandidateDAO.selectACandidate(appId));
			}
			Map<Integer, Offer> topOffersMap = new HashMap<>();
			for (Applications app : topApplications) {
				int appId = app.getOfferId();
				topOffersMap.put(appId, OfferDAO.selectAnOffer(appId));
			}

			Map<Integer, Candidate> topCandidatesMap = new HashMap<>();
			for (Applications app : topApplications) {
				int appId = app.getCandidateId();
				topCandidatesMap.put(appId, CandidateDAO.selectACandidate(appId));
			}
			Map<Integer, Offer> recentOffersMap = new HashMap<>();
			for (Applications app : mostRecentApplications) {
				int appId = app.getOfferId();
				recentOffersMap.put(appId, OfferDAO.selectAnOffer(appId));
			}

			Map<Integer, Candidate> recentCandidatesMap = new HashMap<>();
			for (Applications app : mostRecentApplications) {
				int appId = app.getCandidateId();
				recentCandidatesMap.put(appId, CandidateDAO.selectACandidate(appId));
			}
			Map<Integer, Offer> pendingOffersMap = new HashMap<>();
			for (Applications app : pendingApplications) {
				int appId = app.getOfferId();
				pendingOffersMap.put(appId, OfferDAO.selectAnOffer(appId));
			}

			Map<Integer, Candidate> pendingCandidatesMap = new HashMap<>();
			for (Applications app : pendingApplications) {
				int appId = app.getCandidateId();
				pendingCandidatesMap.put(appId, CandidateDAO.selectACandidate(appId));
			}
			Map<Integer, Offer> employedOffersMap = new HashMap<>();
			for (Applications app : employed) {
				int appId = app.getOfferId();
				employedOffersMap.put(appId, OfferDAO.selectAnOffer(appId));
			}

			Map<Integer, Candidate> employedCandidatesMap = new HashMap<>();
			for (Applications app : employed) {
				int appId = app.getCandidateId();
				employedCandidatesMap.put(appId, CandidateDAO.selectACandidate(appId));
			}
			System.out.print(listAccounts);
			request.setAttribute("candidatesMap", candidatesMap);
			request.setAttribute("offersMap", offersMap);
			request.setAttribute("applications", applications);
			request.setAttribute("topApplications", topApplications);
			request.setAttribute("topCandidatesMap", topCandidatesMap);
			request.setAttribute("topOffersMap", topOffersMap);
			request.setAttribute("recentOffersMap", recentOffersMap);
			request.setAttribute("recentCandidatesMap", recentCandidatesMap);
			request.setAttribute("mostRecentApplications", mostRecentApplications);
			request.setAttribute("pendingCandidatesMap", pendingCandidatesMap);
			request.setAttribute("pendingOffersMap", pendingOffersMap);
			request.setAttribute("pendingApplications", pendingApplications);
			request.setAttribute("employedOffersMap", employedOffersMap);
			request.setAttribute("employedCandidatesMap", employedCandidatesMap);
			request.setAttribute("employed", employed);
			request.setAttribute("listAccounts", listAccounts);
			request.getRequestDispatcher("WEB-INF/view/admin/dashboard.jsp").forward(request, response);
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

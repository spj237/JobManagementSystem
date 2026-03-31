package controller.candidate;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import at.favre.lib.crypto.bcrypt.BCrypt;
import model.candidate.Candidate;
import model.candidate.CandidateDAO;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public LoginServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		String id = request.getParameter("offerId");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String source = request.getParameter("source");
		Candidate candidate = new Candidate(email, password);

		if (email.isBlank() || password.isBlank()) {
			request.setAttribute("fill", "fill all inputs");
			request.setAttribute("candidate", candidate);
			request.getRequestDispatcher("WEB-INF/view/candidates/login.jsp").forward(request, response);
			return;
		}

		String hashedPassword = CandidateDAO.getPassword(email);
		Candidate admin = CandidateDAO.getAdminInfo();
		String adminPassword = admin.getPassword();
		String adminEmail = admin.getEmail();
		
		if (adminEmail.equals(email)) {
			BCrypt.Result adminResult = BCrypt.verifyer().verify(password.toCharArray(), adminPassword);
			System.out.print("email ok");
			if (adminResult.verified) {
				HttpSession session = request.getSession();
//				request.setAttribute("candidate", candidate);
				session.setAttribute("admin", "welcome sir");
				session.setAttribute("user", admin);

				if (id != null && !id.isBlank()) {
					int offerId = Integer.parseInt(id);

					request.setAttribute("offerId", offerId);
					request.getRequestDispatcher("getApplicationForm?offerId=" + offerId).forward(request, response);

					return;
				}
				if (source != null && !source.isBlank()) {
					response.sendRedirect("boardValidation");

					return;
				}
				response.sendRedirect("loadOffers");
//				request.getRequestDispatcher("loadOffers").forward(request, response);
				return;
			}
			System.out.print("pass no ok");
		}
		if (hashedPassword == null || hashedPassword.isBlank()) {
			request.setAttribute("invalid", "this infos are invalid");
			request.setAttribute("candidate", candidate);
			request.getRequestDispatcher("WEB-INF/view/candidates/login.jsp").forward(request, response);
			return;
		}
	
		
		
		BCrypt.Result result = BCrypt.verifyer().verify(password.toCharArray(), hashedPassword);

		if (!result.verified) {
			request.setAttribute("invalid", "this infos are invalid");
			request.setAttribute("candidate", candidate);
			request.getRequestDispatcher("WEB-INF/view/candidates/login.jsp").forward(request, response);
			return;
		}

		HttpSession session = request.getSession();
//		request.setAttribute("candidate", candidate);
		session.setAttribute("user", candidate);
		if (id != null && !id.isBlank()) {
			int offerId = Integer.parseInt(id);

			request.setAttribute("offerId", offerId);
			request.getRequestDispatcher("getApplicationForm?offerId=" + offerId).forward(request, response);

			return;
		}
		if (source != null && !source.isBlank() ) {
			response.sendRedirect("boardValidation");

			return;
		}
		
		response.sendRedirect("loadOffers");
//		request.getRequestDispatcher("loadOffers").forward(request, response);

	}

}

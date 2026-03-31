package controller.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import at.favre.lib.crypto.bcrypt.BCrypt;
import model.candidate.Candidate;
import model.candidate.CandidateDAO;
import util.DB;

/**
 * Servlet implementation class UpdateAdminInfo
 */
@WebServlet("/updateAdminInfo")
public class UpdateAdminInfo extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UpdateAdminInfo() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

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
			String oldPassword = request.getParameter("oldPassword");
			String newPassword = request.getParameter("newPassword");
			String cfmnewPassword = request.getParameter("cfmnewPassword");
			String admPass = CandidateDAO.getAdminInfo().getPassword();
			BCrypt.Result adminResult = BCrypt.verifyer().verify(oldPassword.toCharArray(), admPass);
			if (adminResult.verified) {
				if (cfmnewPassword.equals(newPassword)) {
					String newHashedPassword = BCrypt.withDefaults().hashToString(12, cfmnewPassword.toCharArray());
					CandidateDAO.updateAdminPass(newHashedPassword);
					return;
				}
				response.getWriter().write("confirmation password is different from the newpassword");
				return;
			}
			response.getWriter().write("wrong password");

		}

	}
}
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
 * Servlet implementation class SignUpServlet
 */
@WebServlet("/signup")
public class SignUpServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
    public SignUpServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String username=request.getParameter("username");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		Candidate candidate=null;
		if(username.isBlank()|| email.isBlank() ||password.isBlank()) {
			candidate=new Candidate(username,email,password);
			request.setAttribute("error2", "fill all the inputs");
			request.setAttribute("candidate", candidate);
			request.getRequestDispatcher("WEB-INF//view/candidates/signup.jsp").forward(request, response);
			return;
		}else if(password.length()<6){
			candidate=new Candidate(username,email,password);
			request.setAttribute("error1", "password too short atleast 6characters");
			request.setAttribute("candidate", candidate);
			request.getRequestDispatcher("WEB-INF/view/candidates/signup.jsp").forward(request, response);
			return;
		}else if(!email.contains("@")) {
			candidate=new Candidate(username,email,password);
			request.setAttribute("use", "enter a valid email");
			request.setAttribute("candidate", candidate);
			request.getRequestDispatcher("WEB-INF/view/candidates/signup.jsp").forward(request, response);
			return;
		}
		candidate=new Candidate(username,email,password);
		if(CandidateDAO.exist(candidate)) {
			
			request.setAttribute("use", "this email is already in use");
			request.setAttribute("candidate", candidate);
			request.getRequestDispatcher("WEB-INF/view/candidates/signup.jsp").forward(request, response);
			return;
		}
		BCrypt.Hasher hasher= BCrypt.withDefaults();
		String hashedPassword=hasher.hashToString(12, password.toCharArray());
		

		candidate=new Candidate(username,email,hashedPassword);
		CandidateDAO.register(candidate);
		
	HttpSession session=request.getSession();
//	request.setAttribute("candidate",candidate);
	session.setAttribute("user",candidate);
	response.sendRedirect("loadOffers");
//	request.getRequestDispatcher("loadOffers").forward(request, response);
		
		
	}

}

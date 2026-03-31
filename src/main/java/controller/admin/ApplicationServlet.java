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

import model.admin.ApplicationDAO;
import model.admin.Applications;
import model.candidate.Candidate;
import model.candidate.CandidateDAO;

/**
 * Servlet implementation class ApplicationServlet
 */
@WebServlet("/applicationServlet")
public class ApplicationServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ApplicationServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = request.getSession(false);
		Candidate user = (Candidate) session.getAttribute("user");
		
		if(user!=null){
			String id=request.getParameter("offerId");
			String offerTitle=request.getParameter("offerTitle");
			String cvUrl=request.getParameter("cvUrl");
			String date=request.getParameter("applicationDate");
			
			if(cvUrl.isBlank()){
				request.getRequestDispatcher("WEB-INF/view/candidates/applicationform.jsp").forward(request, response);
				return;
			}
			SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
			Date utilDate=null;
			int offerId=0;
			try {
				 offerId=Integer.parseInt(id);
				utilDate = format.parse(date);
				java.sql.Date applicationDate=new java.sql.Date(utilDate.getTime());
				
				int candidateId=CandidateDAO.getId(user);
				Applications application=new Applications(cvUrl,applicationDate,offerId,candidateId);
			ApplicationDAO.addApplication(application);
			response.sendRedirect("loadOffers");
			} catch (ParseException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}

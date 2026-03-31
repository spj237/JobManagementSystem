package controller.candidate;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class GetLoginForm
 */
@WebServlet("/getLoginForm")
public class GetLoginForm extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public GetLoginForm() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String button=request.getParameter("button");
		String offerId=request.getParameter("offerId");
		if("apply".equals(button) && offerId!=null) {
//			request.setAttribute("offerId", Integer.parseInt(offerId));
			request.setAttribute("source", button);
			request.getRequestDispatcher("WEB-INF/view/candidates/login.jsp?offerId="+offerId).forward(request, response);
			return;
		}
		if("myBoard".equals(button)) {
			System.out.print("enter source");
//			request.setAttribute("source", button);
			request.getRequestDispatcher("WEB-INF/view/candidates/login.jsp?source="+button).forward(request, response);
			return;
		}
		request.getRequestDispatcher("WEB-INF/view/candidates/login.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}

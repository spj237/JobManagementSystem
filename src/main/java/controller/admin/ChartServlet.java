package controller.admin;

import java.io.IOException;
import java.io.OutputStream;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.jfree.chart.ChartFactory;
import org.jfree.chart.ChartUtilities;
import org.jfree.chart.JFreeChart;
import org.jfree.data.category.DefaultCategoryDataset;

import model.admin.ApplicationDAO;

/**
 * Servlet implementation class ChartServlet
 */
@WebServlet("/chart")
public class ChartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChartServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	Map<String,Integer> data=ApplicationDAO.getAppCountPerOffer();
	DefaultCategoryDataset dataset=new DefaultCategoryDataset();
		for(Map.Entry<String, Integer> entry:data.entrySet()) {
			dataset.addValue(entry.getValue(),"Application", entry.getKey());
		}
		JFreeChart chart=ChartFactory.createBarChart("applications per job", "job offer", "number of applications", dataset);
		response.setContentType("image/png");
		OutputStream out=response.getOutputStream();
		ChartUtilities.writeChartAsPNG(out, chart, 800,600, null);
		out.close();
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}

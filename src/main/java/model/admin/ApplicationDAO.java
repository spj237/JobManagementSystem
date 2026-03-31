package model.admin;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import util.DB;

public class ApplicationDAO {
	public static void addApplication(Applications application) {
		Connection con = DB.getConnection();
		String query = "insert into gestioncandidature.application(cv_url,application_date,offer_id,candidate_id,status) values(?,?,?,?,?)";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1, application.getCvUrl());
			stmt.setDate(2, application.getApplicationDate());
			stmt.setInt(3, application.getOfferId());
			stmt.setInt(4, application.getCandidateId());
			stmt.setString(5,"applied");
			int rs = stmt.executeUpdate();
			if (rs > 0) {
				System.out.print("addedoffer");
			}
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	
	public static List<Applications> selectAllApplications() {
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.application";
		 List<Applications> applications=new ArrayList<>();
		try {
			Statement stmt = con.createStatement();
			ResultSet rs=stmt.executeQuery(query);
			while(rs.next()) {
				int id=rs.getInt("id");
				String cvUrl=rs.getString("cv_url");
				Date applicationDate=rs.getDate("application_date");
				int offerId=rs.getInt("offer_id");
				int candidateId=rs.getInt("candidate_id");
				String status=rs.getString("status");
				Applications application=new Applications(id,cvUrl,applicationDate,offerId,candidateId,status);
				applications.add(application);
				
			}
			
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return applications;
	}
	public static Applications selectAnApplications(int id) {
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.application where id=?";
		 Applications application=null;
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setInt(1, id);
			ResultSet rs=stmt.executeQuery();
			if(rs.next()) {
				int idApp=rs.getInt("id");
				String cvUrl=rs.getString("cv_url");
				Date applicationDate=rs.getDate("application_date");
				int offerId=rs.getInt("offer_id");
				int candidateId=rs.getInt("candidate_id");
				String status=rs.getString("status");
			    application=new Applications(idApp,cvUrl,applicationDate,offerId,candidateId,status);
			
			}
			
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return application;
	}
	public static void updateStatus(int id,String status) {
		Connection con = DB.getConnection();
		String query = "update gestioncandidature.application set status=? where id=?";
		 Applications application=null;
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1,status);
			stmt.setInt(2, id);
			int rs=stmt.executeUpdate();
			if(rs>0) {
				System.out.print("updated app");
			
			}
			
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}
	public static List<Applications> selectAllTopApplications() {
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.application where status=?";
		 List<Applications> applications=new ArrayList<>();
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1,"qualified");
			ResultSet rs=stmt.executeQuery();
			while(rs.next()) {
				int id=rs.getInt("id");
				String cvUrl=rs.getString("cv_url");
				Date applicationDate=rs.getDate("application_date");
				int offerId=rs.getInt("offer_id");
				int candidateId=rs.getInt("candidate_id");
				String status=rs.getString("status");
				Applications application=new Applications(id,cvUrl,applicationDate,offerId,candidateId,status);
				applications.add(application);
				
			}
			
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return applications;
	}
	public static List<Applications> mostRecentApplications() {
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.application order by application_date desc";
		 List<Applications> applications=new ArrayList<>();
		try {
			Statement stmt = con.createStatement();
			ResultSet rs=stmt.executeQuery(query);
			while(rs.next()) {
				int id=rs.getInt("id");
				String cvUrl=rs.getString("cv_url");
				Date applicationDate=rs.getDate("application_date");
				int offerId=rs.getInt("offer_id");
				int candidateId=rs.getInt("candidate_id");
				String status=rs.getString("status");
				Applications application=new Applications(id,cvUrl,applicationDate,offerId,candidateId,status);
				applications.add(application);
				
			}
			
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return applications;
	}
	public static List<Applications> pendingApplications() {
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.application where status=?";
		 List<Applications> applications=new ArrayList<>();
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1,"review");
			ResultSet rs=stmt.executeQuery();
			while(rs.next()) {
				int id=rs.getInt("id");
				String cvUrl=rs.getString("cv_url");
				Date applicationDate=rs.getDate("application_date");
				int offerId=rs.getInt("offer_id");
				int candidateId=rs.getInt("candidate_id");
				String status=rs.getString("status");
				Applications application=new Applications(id,cvUrl,applicationDate,offerId,candidateId,status);
				applications.add(application);
				
			}
			
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return applications;
	}
	public static List<Applications> employed() {
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.application where status=?";
		 List<Applications> applications=new ArrayList<>();
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1,"employed");
			ResultSet rs=stmt.executeQuery();
			while(rs.next()) {
				int id=rs.getInt("id");
				String cvUrl=rs.getString("cv_url");
				Date applicationDate=rs.getDate("application_date");
				int offerId=rs.getInt("offer_id");
				int candidateId=rs.getInt("candidate_id");
				String status=rs.getString("status");
				Applications application=new Applications(id,cvUrl,applicationDate,offerId,candidateId,status);
				applications.add(application);
				
			}
			
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return applications;
	}
	public static Map<String,Integer> getAppCountPerOffer() {
		Connection con = DB.getConnection();
		String query = "select off.title,count(app.id) as total from offer as off left join application app on off.id=app.offer_id group by off.title";
		Map<String,Integer> data=new HashMap<>();
		try {
			Statement stmt = con.createStatement();
			ResultSet rs=stmt.executeQuery(query);
			while(rs.next()) {
				
				String title=rs.getString("title");
				int count=rs.getInt("total");
				data.put(title, count);
				
			}
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return data;
	}
}

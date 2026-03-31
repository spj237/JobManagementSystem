package model.candidate;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import at.favre.lib.crypto.bcrypt.BCrypt;
import model.admin.Offer;
import util.DB;

public class CandidateDAO {
	public static void register(Candidate candidate) {
		Connection con = DB.getConnection();
		String query = "insert into gestioncandidature.candidate(name,email,password) values(?,?,?)";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1, candidate.getName());
			stmt.setString(2, candidate.getEmail());
			stmt.setString(3, candidate.getPassword());

			int rs = stmt.executeUpdate();
			if (rs > 0) {
				System.out.print("true");
			} else {
				System.out.print("false");
			}
			con.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public static boolean isregistered(Candidate candidate) {
		boolean isregistered = false;
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.candidate where email=? and password=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);

			stmt.setString(1, candidate.getEmail());
			stmt.setString(2, candidate.getPassword());
			ResultSet rs = stmt.executeQuery();
			if (rs.next()) {
				isregistered = true;
			}
			con.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return isregistered;
	}

	public static boolean exist(Candidate candidate) {
		boolean exist = false;
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.candidate where email=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);

			stmt.setString(1, candidate.getEmail());

			ResultSet rs = stmt.executeQuery();
			if (rs.next()) {
				exist = true;

			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return exist;
	}

	public static String getPassword(String email) {
		String password = null;
		Connection con = DB.getConnection();
		String query = "select password from gestioncandidature.candidate where email=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);

			stmt.setString(1, email);

			ResultSet rs = stmt.executeQuery();
			if (rs.next()) {
				password = rs.getString("password");
			}

			con.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return password;
	}
	public static int getId(Candidate candidate) {
		int candidateId=0;
		Connection con = DB.getConnection();
		String query = "select id from gestioncandidature.candidate where email=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);

			stmt.setString(1, candidate.getEmail());

			ResultSet rs = stmt.executeQuery();
			if (rs.next()) {
				candidateId = rs.getInt("id");
			}

			con.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return candidateId;
	}
	
	public static Candidate getAdminInfo() {
		Candidate admin=null;
		Connection con = DB.getConnection();
		String query = "select * from gestioncandidature.admin where id=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
            stmt.setInt(1, 1);

			ResultSet rs = stmt.executeQuery();
			String email=null;
			String password=null;
			if(rs.next()) {
				 email=rs.getString("email");
				 password=rs.getString("password");
			}
			admin=new Candidate(email,password);
			con.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return admin;
	}
	public static Candidate selectACandidate(int id) {
		Connection con = DB.getConnection();
		Candidate candidate=null;
		String query = "select * from gestioncandidature.candidate where id=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setInt(1, id);
			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				
				String name = rs.getString("name");
				String email = rs.getString("email");
				candidate = new Candidate();
				candidate.setName(name);
				candidate.setEmail(email);
			}
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return candidate;
	}
	public static List<Candidate> selectAllCandidate() {
		Connection con = DB.getConnection();
		List<Candidate> candidates=new ArrayList<>();
		String query = "select * from gestioncandidature.candidate";
		try {
			Statement stmt = con.createStatement();
			
			ResultSet rs = stmt.executeQuery(query);
			while (rs.next()) {
				int id=rs.getInt("id");
				String name = rs.getString("name");
				String email = rs.getString("email");
				Candidate candidate = new Candidate();
				candidate.setId(id);
				candidate.setName(name);
				candidate.setEmail(email);
				candidates.add(candidate);
			}
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return candidates;
	}
	public static void deleteAccount(int id) {
		Connection con = DB.getConnection();
		Candidate candidate=null;
		String query = "delete from gestioncandidature.candidate where id=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setInt(1, id);
			int rs = stmt.executeUpdate();
			
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}
	public static void updateAdminPass(String password) {
		
		Connection con = DB.getConnection();
		String query = "update gestioncandidature.admin set password=? where id=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
            stmt.setString(1, password);
            stmt.setInt(2,1);

			int rs = stmt.executeUpdate();
			;
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	
	}
	
}

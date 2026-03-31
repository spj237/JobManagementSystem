package model.admin;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import util.DB;

public class OfferDAO {
	public static List<Offer> selectAllOffers() {
		Connection con = DB.getConnection();
		List<Offer> listOffers = new ArrayList<>();
		String query = "select * from gestioncandidature.offer";
		try {
			PreparedStatement stmt = con.prepareStatement(query);

			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("id");
				String title = rs.getString("title");
				String description = rs.getString("description");
				Date publishedDate = rs.getDate("published_date");
				String image = rs.getString("img_path");
				Offer offer = new Offer(id, title, description, publishedDate, image);
				listOffers.add(offer);
			}
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return listOffers;
	}

	public static Offer selectAnOffer(int id) {
		Connection con = DB.getConnection();
		Offer offer=null;
		String query = "select * from gestioncandidature.offer where id=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setInt(1, id);
			ResultSet rs = stmt.executeQuery();
			while (rs.next()) {
				int idVal = rs.getInt("id");
				String title = rs.getString("title");
				String description = rs.getString("description");
				Date publishedDate = rs.getDate("published_date");
				String image = rs.getString("img_path");
			 offer = new Offer(idVal, title, description, publishedDate, image);
				
			}
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return offer;
	}
	

	public static void addOffers(Offer offer) {
		Connection con = DB.getConnection();
		String query = "insert into gestioncandidature.offer(title,description,published_date,img_path) values(?,?,?,?)";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1, offer.getTitle());
			stmt.setString(2, offer.getDescription());
			stmt.setDate(3, offer.getPublishedDate());
			stmt.setString(4, offer.getImage());

			int rs = stmt.executeUpdate();
			if (rs > 0) {
				System.out.print("added");
			}
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public static void deleteOffers(int id) {
		Connection con = DB.getConnection();
		String query = "delete from gestioncandidature.offer where id=?";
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

	public static void updateOffers(int id, Offer offer) {
		Connection con = DB.getConnection();
		String query = "update gestioncandidature.offer set title=? ,description=? ,published_date=? ,img_path=?  where id=?";
		try {
			PreparedStatement stmt = con.prepareStatement(query);
			stmt.setString(1, offer.getTitle());
			stmt.setString(2, offer.getDescription());
			stmt.setDate(3, offer.getPublishedDate());
			stmt.setString(4, offer.getImage());
			stmt.setInt(5, id);
			stmt.executeUpdate();
			con.close();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}

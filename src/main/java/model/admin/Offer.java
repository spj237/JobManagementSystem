package model.admin;

import java.sql.Date;

public class Offer {
	private int id;
private String title;
private String description;
private Date publishedDate;
private String image;

public Offer() {
	super();
}

public Offer(String title, String description, Date publishedDate, String image) {
	
	this.title = title;
	this.description = description;
	this.publishedDate = publishedDate;
	this.image = image;
}

public Offer(int id, String title, String description, Date publishedDate, String image) {
	super();
	this.id = id;
	this.title = title;
	this.description = description;
	this.publishedDate = publishedDate;
	this.image = image;
}

public int getId() {
	return id;
}

public void setId(int id) {
	this.id = id;
}

public String getTitle() {
	return title;
}

public void setTitle(String title) {
	this.title = title;
}

public String getDescription() {
	return description;
}

public void setDescription(String description) {
	this.description = description;
}

public Date getPublishedDate() {
	return publishedDate;
}

public void setPublishedDate(Date publishedDate) {
	this.publishedDate = publishedDate;
}

public String getImage() {
	return image;
}

public void setImage(String image) {
	this.image = image;
}

}

package model.admin;

import java.sql.Date;

public class Applications {
	private int id;
	private String cvUrl;
	private Date applicationDate;
	private int offerId;
	private int candidateId;
	private String status;

	public Applications() {
		
	}

	public Applications(int id, String cvUrl, Date applicationDate, int offerId, int candidateId, String status) {
		super();
		this.id = id;
		this.cvUrl = cvUrl;
		this.applicationDate = applicationDate;
		this.offerId = offerId;
		this.candidateId = candidateId;
		this.status = status;
	}

	public Applications(String cvUrl, Date applicationDate, int offerId, int candidateId) {
	
		this.cvUrl = cvUrl;
		this.applicationDate = applicationDate;
		this.offerId = offerId;
		this.candidateId = candidateId;
	}

	public Applications(String cvUrl, Date applicationDate, int offerId, int candidateId, String status) {
	
		this.cvUrl = cvUrl;
		this.applicationDate = applicationDate;
		this.offerId = offerId;
		this.candidateId = candidateId;
		this.status = status;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getCvUrl() {
		return cvUrl;
	}

	public void setCvUrl(String cvUrl) {
		this.cvUrl = cvUrl;
	}

	public Date getApplicationDate() {
		return applicationDate;
	}

	public void setApplicationDate(Date applicationDate) {
		this.applicationDate = applicationDate;
	}

	public int getOfferId() {
		return offerId;
	}

	public void setOfferId(int offerId) {
		this.offerId = offerId;
	}

	public int getCandidateId() {
		return candidateId;
	}

	public void setCandidateId(int candidateId) {
		this.candidateId = candidateId;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

}

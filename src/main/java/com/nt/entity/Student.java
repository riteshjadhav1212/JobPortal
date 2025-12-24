package com.nt.entity;

import org.springframework.stereotype.Controller;

@Controller
public class Student {
	private String fullName;
	private String emailId;
	private String course;
	private String contactNo;
	private String education;
	private String password;
	
	public Student(String fullName, String emailId, String course, String contactNo, String education,
			String password) {
		this.fullName = fullName;
		this.emailId = emailId;
		this.course = course;
		this.contactNo = contactNo;
		this.education = education;
		this.password = password;
	}
	public Student() {}
	
	
	public String getFullName() {
		return fullName;
	}
	public void setFullName(String fullName) {
		this.fullName = fullName;
	}
	public String getEmailId() {
		return emailId;
	}
	public void setEmailId(String emailId) {
		this.emailId = emailId;
	}
	public String getCourse() {
		return course;
	}
	public void setCourse(String course) {
		this.course = course;
	}
	public String getContactNo() {
		return contactNo;
	}
	public void setContactNo(String contactNo) {
		this.contactNo = contactNo;
	}
	public String getEducation() {
		return education;
	}
	public void setEducation(String education) {
		this.education = education;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	@Override
	public String toString() {
		return "Student [fullName=" + fullName + ", emailId=" + emailId + ", course=" + course + ", contactNo="
				+ contactNo + ", education=" + education + ", password=" + password + "]";
	}
	
	}


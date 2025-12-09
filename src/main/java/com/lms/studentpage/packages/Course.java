package com.lms.studentpage.packages;

public class Course {

    private String courseName;
    private String description;
    private String mentorName;
    private double price;
    private String thumbnail;
    private String mentorImage;

    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getMentorName() {
        return mentorName;
    }

    public void setMentorName(String mentorName) {
        this.mentorName = mentorName;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getThumbnail() {
        return thumbnail;
    }

    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }

    public String getMentorImage() {
        return mentorImage;
    }

    public void setMentorImage(String mentorImage) {
        this.mentorImage = mentorImage;
    }
}
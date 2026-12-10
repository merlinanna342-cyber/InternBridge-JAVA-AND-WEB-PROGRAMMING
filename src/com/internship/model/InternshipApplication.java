package com.internship.model;

public class InternshipApplication {
    private final String username;
    private final String opportunity;
    private final String phone;
    private final String institution;
    private final String degree;
    private final int graduationYear;
    private final String skills;
    private final String motivation;

    public InternshipApplication(String username, String opportunity, String phone,
            String institution, String degree, int graduationYear, String skills,
            String motivation) {
        this.username = username;
        this.opportunity = opportunity;
        this.phone = phone;
        this.institution = institution;
        this.degree = degree;
        this.graduationYear = graduationYear;
        this.skills = skills;
        this.motivation = motivation;
    }

    public String getUsername() { return username; }
    public String getOpportunity() { return opportunity; }
    public String getPhone() { return phone; }
    public String getInstitution() { return institution; }
    public String getDegree() { return degree; }
    public int getGraduationYear() { return graduationYear; }
    public String getSkills() { return skills; }
    public String getMotivation() { return motivation; }
}

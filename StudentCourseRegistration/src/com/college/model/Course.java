
package com.college.model;

public class Course {

    private int id;
    private String name;
    private String instructor;
    private String duration;
    private int totalSeats;
    private int availableSeats;

    public Course(int id, String name, String instructor,
                  String duration, int totalSeats, int availableSeats) {

        this.id = id;
        this.name = name;
        this.instructor = instructor;
        this.duration = duration;
        this.totalSeats = totalSeats;
        this.availableSeats = availableSeats;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getInstructor() { return instructor; }
    public String getDuration() { return duration; }
    public int getTotalSeats() { return totalSeats; }
    public int getAvailableSeats() { return availableSeats; }

    public void setAvailableSeats(int availableSeats) {
        this.availableSeats = availableSeats;
    }
}

package com.nt.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Appointment {
    private String doctorName;
    private String patientName;
    private String email;
    private String phone;
    private String appointmentDate;
    private String issue;

    // Getters and Setters
}

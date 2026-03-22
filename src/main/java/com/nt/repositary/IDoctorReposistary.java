package com.nt.repositary;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nt.entity.Doctor;

public interface IDoctorReposistary extends JpaRepository<Doctor, Integer> {

}

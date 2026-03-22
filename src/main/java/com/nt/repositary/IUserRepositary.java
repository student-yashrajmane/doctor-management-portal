package com.nt.repositary;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nt.entity.Patients;

public interface IUserRepositary extends JpaRepository<Patients, Long>
{
	Optional<Patients> findByUsernameAndPassword(String username, String password);
}

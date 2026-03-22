package com.nt.entity;

import java.time.LocalDateTime;

import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.SQLDelete;
import org.hibernate.annotations.SQLRestriction;
import org.hibernate.annotations.UpdateTimestamp;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;

@Data
@Entity
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Table(name = "MVC_Mini_Doctor")
@SQLDelete(sql = "UPDATE MVC_MINI_DOCTOR SET STATUS ='inactive' WHERE ID=? AND UPDATE_COUNT=?")
@SQLRestriction("status <> 'inactive'")
public class Doctor 
{
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Integer id;
	@NonNull
	private String name;
	@NonNull
	private String addrs;
	@NonNull
	private String specialization;
	@NonNull
	private Double fee;
	private Double netFee;
	
	private String status = "active";
	
	
	//metadata
	@CreationTimestamp
	@Column(updatable = false,insertable = true)
	private LocalDateTime createdAt;
	
	@UpdateTimestamp
	@Column(insertable = false,updatable = true)
	private LocalDateTime updatedAt;
	
	private String createdBy;
	private String updatedBy;
	
	@Version
	private Integer updateCount;
}

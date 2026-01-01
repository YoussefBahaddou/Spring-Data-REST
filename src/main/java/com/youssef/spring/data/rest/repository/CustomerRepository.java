package com.youssef.spring.data.rest.repository;

import com.youssef.spring.data.rest.model.*;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CustomerRepository extends JpaRepository<Customer, Long> {
}


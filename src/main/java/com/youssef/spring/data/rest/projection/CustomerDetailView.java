package com.youssef.spring.data.rest;

import com.youssef.spring.data.rest.model.*;
import org.springframework.data.rest.core.config.Projection;

@Projection(name = "CustomerDetails", types = Customer.class)
public interface CustomerDetailView {
    public String getname();
    public String getemailAddress();
}


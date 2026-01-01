package com.youssef.spring.data.rest.model;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.util.List;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Customer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;
    private String emailAddress;

    @OneToMany(mappedBy = "Customer", fetch = FetchType.EAGER)
    @ToString.Exclude
    private List<BankAccount> BankAccounts;
}


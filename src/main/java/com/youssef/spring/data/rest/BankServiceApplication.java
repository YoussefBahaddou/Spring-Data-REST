package com.youssef.spring.data.rest;

import com.youssef.spring.data.rest.model.*;
import com.youssef.spring.data.rest.model.*;
import ma.rest.tp11_spring_data_rest.repositories.CustomerRepository;
import ma.rest.tp11_spring_data_rest.repositories.BankAccountRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.data.rest.core.config.RepositoryRestConfiguration;

import java.util.Date;

@SpringBootApplication
public class BankServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(BankServiceApplication.class, args);
    }

    @Bean
    CommandLineRunner start(BankAccountRepository BankAccountRepository, CustomerRepository CustomerRepository, RepositoryRestConfiguration restConfiguration){
        return args -> {
            restConfiguration.exposeIdsFor(BankAccount.class);

            Customer c1 = CustomerRepository.save(new Customer(null, "Amal", null, null));
            Customer c2 = CustomerRepository.save(new Customer(null, "Ali", null, null));

            BankAccountRepository.save(new BankAccount(null, Math.random() * 9000, new Date(), AccountType.SAVINGS, c1));
            BankAccountRepository.save(new BankAccount(null, Math.random() * 9000, new Date(), AccountType.CHECKING, c1));
            BankAccountRepository.save(new BankAccount(null, Math.random() * 9000, new Date(), AccountType.SAVINGS, c2));

            BankAccountRepository.findAll().forEach(c -> {
                System.out.println(c.toString());
            });
        };
    }
}


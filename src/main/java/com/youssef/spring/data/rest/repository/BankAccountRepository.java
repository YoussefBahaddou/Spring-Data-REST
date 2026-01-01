package com.youssef.spring.data.rest.repository;

import com.youssef.spring.data.rest.model.enums.AccountType;
import com.youssef.spring.data.rest.model.*;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.data.rest.core.annotation.RepositoryRestResource;
import org.springframework.data.rest.core.annotation.RestResource;
import java.util.List;

@RepositoryRestResource(path = "BankAccounts", collectionResourceRel = "BankAccounts", itemResourceRel = "BankAccount")
public interface BankAccountRepository extends JpaRepository<BankAccount, Long> {
    @RestResource(path = "/byType")
    public List<BankAccount> findByType(@Param("t") AccountType type);
}

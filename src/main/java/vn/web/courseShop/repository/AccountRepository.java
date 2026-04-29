package vn.web.courseShop.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import vn.web.courseShop.domain.Account;
import vn.web.courseShop.domain.Role;

public interface AccountRepository extends JpaRepository<Account, Long> {
    Account findByEmail(String email);
    boolean existsByEmail(String mail);
    List<Account> findAllByRole(Role role);
}

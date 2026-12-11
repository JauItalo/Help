package br.com.helpdesk.user.repository;

import br.com.helpdesk.user.domain.Role;
import br.com.helpdesk.user.domain.RoleName;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface RoleRepository extends JpaRepository<Role, Integer> {

    Optional<Role> findByName(RoleName name);
}

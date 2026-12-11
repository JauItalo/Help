package br.com.helpdesk.sla.repository;

import br.com.helpdesk.sla.domain.SlaConfig;
import br.com.helpdesk.ticket.domain.Priority;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SlaConfigRepository extends JpaRepository<SlaConfig, UUID> {

    Optional<SlaConfig> findByCategoryIdAndPriority(UUID categoryId, Priority priority);

    List<SlaConfig> findByCategoryId(UUID categoryId);
}

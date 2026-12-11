package br.com.helpdesk.history.repository;

import br.com.helpdesk.history.domain.TicketHistory;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TicketHistoryRepository extends JpaRepository<TicketHistory, UUID> {

    List<TicketHistory> findByTicketIdOrderByCreatedAtAsc(UUID ticketId);
}

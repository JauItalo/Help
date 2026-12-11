package br.com.helpdesk.ticket.repository;

import br.com.helpdesk.ticket.domain.Ticket;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;

public interface TicketRepository extends JpaRepository<Ticket, UUID>, JpaSpecificationExecutor<Ticket> {

    Optional<Ticket> findByProtocol(String protocol);

    @Query(value = "SELECT nextval('ticket_protocol_seq')", nativeQuery = true)
    Long nextProtocolNumber();
}
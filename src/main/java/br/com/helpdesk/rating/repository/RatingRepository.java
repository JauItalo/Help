package br.com.helpdesk.rating.repository;

import br.com.helpdesk.rating.domain.Rating;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface RatingRepository extends JpaRepository<Rating, UUID> {

    Optional<Rating> findByTicketId(UUID ticketId);

    boolean existsByTicketId(UUID ticketId);
}

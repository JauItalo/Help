package br.com.helpdesk.comment.repository;

import br.com.helpdesk.comment.domain.Comment;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CommentRepository extends JpaRepository<Comment, UUID> {

    List<Comment> findByTicketIdOrderByCreatedAtAsc(UUID ticketId);

    List<Comment> findByTicketIdAndInternalFalseOrderByCreatedAtAsc(UUID ticketId);
}

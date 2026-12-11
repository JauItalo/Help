package br.com.helpdesk.attachment.repository;

import br.com.helpdesk.attachment.domain.Attachment;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AttachmentRepository extends JpaRepository<Attachment, UUID> {

    List<Attachment> findByTicketIdOrderByCreatedAtAsc(UUID ticketId);
}

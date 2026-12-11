package br.com.helpdesk.notification.repository;

import br.com.helpdesk.notification.domain.Notification;
import br.com.helpdesk.notification.domain.NotificationStatus;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface NotificationRepository extends JpaRepository<Notification, UUID> {

    List<Notification> findByStatusOrderByCreatedAtAsc(NotificationStatus status);
}

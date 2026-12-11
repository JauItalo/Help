package br.com.helpdesk.attachment.domain;

import br.com.helpdesk.comment.domain.Comment;
import br.com.helpdesk.common.audit.BaseEntity;
import br.com.helpdesk.ticket.domain.Ticket;
import br.com.helpdesk.user.domain.User;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
@Builder
@Entity
@Table(name = "attachments")
public class Attachment extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ticket_id", nullable = false, updatable = false)
    private Ticket ticket;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "comment_id", updatable = false)
    private Comment comment;

    @Column(nullable = false, updatable = false, length = 255)
    private String fileName;

    @Column(nullable = false, updatable = false, unique = true, length = 100)
    private String storedName;

    @Column(nullable = false, updatable = false, length = 150)
    private String contentType;

    @Column(nullable = false, updatable = false)
    private long sizeBytes;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "uploaded_by", nullable = false, updatable = false)
    private User uploadedBy;
}

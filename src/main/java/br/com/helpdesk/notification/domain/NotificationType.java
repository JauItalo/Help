package br.com.helpdesk.notification.domain;

public enum NotificationType {
    TICKET_OPENED,
    TICKET_ASSIGNED,
    COMMENT_ADDED,
    STATUS_CHANGED,
    TICKET_RESOLVED,
    SLA_NEAR_DUE,
    SLA_BREACHED
}

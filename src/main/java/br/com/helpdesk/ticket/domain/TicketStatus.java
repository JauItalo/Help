package br.com.helpdesk.ticket.domain;

import java.util.EnumSet;
import java.util.Set;

public enum TicketStatus {
    OPEN,
    IN_TRIAGE,
    IN_PROGRESS,
    WAITING_REQUESTER,
    RESOLVED,
    CLOSED,
    CANCELED;

    public Set<TicketStatus> allowedTransitions() {
        return switch (this) {
            case OPEN -> EnumSet.of(IN_TRIAGE, IN_PROGRESS, CANCELED);
            case IN_TRIAGE -> EnumSet.of(IN_PROGRESS, CANCELED);
            case IN_PROGRESS -> EnumSet.of(WAITING_REQUESTER, RESOLVED, CANCELED);
            case WAITING_REQUESTER -> EnumSet.of(IN_PROGRESS, CANCELED);
            case RESOLVED -> EnumSet.of(CLOSED, IN_PROGRESS);
            case CLOSED, CANCELED -> EnumSet.noneOf(TicketStatus.class);
        };
    }

    public boolean canTransitionTo(TicketStatus target) {
        return allowedTransitions().contains(target);
    }

    public boolean isFinal() {
        return this == CLOSED || this == CANCELED;
    }
}
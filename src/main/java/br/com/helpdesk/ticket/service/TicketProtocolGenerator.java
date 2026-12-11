package br.com.helpdesk.ticket.service;

import br.com.helpdesk.ticket.repository.TicketRepository;
import java.time.Clock;
import java.time.Year;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class TicketProtocolGenerator {

    private final TicketRepository ticketRepository;
    private final Clock clock;

    public String next() {
        int year = Year.now(clock).getValue();
        Long number = ticketRepository.nextProtocolNumber();
        return String.format("HD-%d-%06d", year, number);
    }
}
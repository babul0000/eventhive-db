

-- query-1
select bookings.id as booking_id, users.name as attendee_name,
events.id as event_id, events.title as event_title,
bookings.tickets_booked, bookings.total_price, bookings.status
from bookings
inner join users on bookings.attendee_id = users.id
inner join events on bookings.event_id = events.id
order by bookings.id asc;


-- query-2
select events.id as event_id, title, category from events
where not exists (
    select bookings.event_id from bookings
    where bookings.event_id = events.id
)
order by events.id asc;


-- query-3
select events.id as event_id, title, available_seats, price from events
where category = 'tech' and event_date >= '2027-02-01 09:00:00+06'
and available_seats > 0
order by event_date asc, events.id asc;


-- query-4
select events.id as event_id, events.title, count(*) as confirm_booking, sum(tickets_booked) as tickets_sold,
  sum(total_price) as revenue from bookings
  inner join events on bookings.event_id = events.id
where status = 'confirmed'
group by bookings.event_id, events.id, event_id having count(*) > 2
order by revenue desc, events.id asc;

{# {% set nights_booked = 1%}
select * from {{ ref('bronze_bookings') }}
where NIGHTS_BOOKED > {{nights_booked}} #}

{# {% set flag = 1 %}
select * from {{ ref('bronze_bookings') }}
{% if flag == 1 %}
    WHERE NIGHTS_BOOKED > 1
{% else %}
    WHERE NIGHTS_BOOKED = 1
{% endif %} #}

{# {% set cols = ['BOOKING_ID', 'BOOKING_STATUS', 'SERVICE_FEE']%}
select 
{% for col in cols %}
    {{col }}
    {% if not loop.last %},
    {% endif %}
{% endfor %}
FROM {{ref('bronze_bookings')}} #}


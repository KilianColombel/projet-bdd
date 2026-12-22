SELECT table_name, 
       trigger_name,
       trigger_type,
       triggering_event,
       status

FROM USER_TRIGGERS
ORDER BY table_name, 
         trigger_name;


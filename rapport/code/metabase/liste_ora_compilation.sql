SET LINESIZE 180

COLUMN object_type FORMAT A12
COLUMN object_name FORMAT A35
COLUMN message_erreur FORMAT A90

SELECT o.object_type, o.object_name, o.status,
       e.line, e.position, e.text AS message_erreur
FROM user_objects o

LEFT JOIN user_errors e ON e.name = o.object_name
AND e.type = o.object_type
AND e.attribute = 'ERROR'

WHERE o.object_type IN ('VIEW', 'PROCEDURE', 'TRIGGER')
ORDER BY o.object_type, o.object_name, e.sequence;


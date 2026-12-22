SELECT grantee, table_name, '-' AS column_name, privilege, grantable
FROM user_tab_privs_made
WHERE grantee IN ('JO_PUBLIC', 'JO_ORGANISATEUR', 'JO_ADMINISTRATEUR')

UNION ALL

SELECT grantee, table_name, column_name, privilege, grantable
FROM user_col_privs_made
WHERE grantee IN ('JO_PUBLIC', 'JO_ORGANISATEUR', 'JO_ADMINISTRATEUR')

ORDER BY grantee, table_name, column_name, privilege;

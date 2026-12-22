SELECT cst.table_name,
       cst.constraint_name,
       cst.constraint_type,
       cst.search_condition,
       cst.delete_rule,
       cst.status
       cr.column_name AS colonne_referencee,
       r.table_name AS table_referencee,
       cst_col.column_name,
FROM USER_CONSTRAINTS cst

LEFT JOIN USER_CONS_COLUMNS cst_col
ON cst.constraint_name = cst_col.constraint_name

LEFT JOIN ALL_CONSTRAINTS r
ON cst.r_constraint_name = r.constraint_name
AND cst.r_owner = r.owner

LEFT JOIN ALL_CONS_COLUMNS cr
ON r.constraint_name = cr.constraint_name
AND r.owner = cr.owner
AND cst_col.position = cr.position

ORDER BY cst.table_name, 
         cst.constraint_type, 
         cst.constraint_name, 
         cst_col.position;
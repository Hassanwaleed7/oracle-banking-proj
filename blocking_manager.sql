SELECT s.username,
       s.sid,
       s.serial#,
       s.status,
       s.event,
       s.blocking_session,
       CASE
         WHEN s.blocking_session IS NOT NULL
           THEN 'WAITING (Session B - waits for SID ' || s.blocking_session || ')'
         ELSE 'BLOCKER (Session A - holds the row lock)'
       END AS role_in_lock
FROM   v$session s
WHERE  s.blocking_session IS NOT NULL
   OR  s.sid IN (SELECT blocking_session FROM v$session
                 WHERE  blocking_session IS NOT NULL)
ORDER  BY s.blocking_session NULLS FIRST;
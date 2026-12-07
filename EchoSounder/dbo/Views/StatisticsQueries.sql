create view [EchoSounder].[StatisticsQueries] as
       select s.creation_time CreationTime,
              t.dbid DatabaseId,
              DB_NAME(t.dbid) DatabaseName,
              t.objectid ObjectId,
              s.last_execution_time ExecutionTime,
              s.total_worker_time / 1000000.0 TotalWorkerTime,
              s.total_elapsed_time / 1000000.0 TotalElamsedTime,
              s.execution_count ExecutionCount,
              s.last_logical_reads LastLogicalReads,
              s.last_logical_writes LastLogicalWrites,
              s.last_num_physical_reads LastPhysicalReads,
              t.encrypted IsEncrypted,
              Substring(t.text, (s.statement_start_offset / 2) + 1,
                        ((case s.statement_end_offset
                            when -1 then DataLength(t.text)
                            else s.statement_end_offset
                          end - s.statement_start_offset) / 2) + 1) QueryText,
              p.query_plan QueryPlanXml
         from sys.dm_exec_query_stats s
  cross apply sys.dm_exec_sql_text(s.sql_handle) t
  cross apply sys.dm_exec_query_plan(s.plan_handle) p;
  

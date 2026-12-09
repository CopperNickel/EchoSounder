create view [EchoSounder].[StatisticsCachedQueries] as
       select s.creation_time CreationTime,
              t.dbid DatabaseId,
              DB_NAME(t.dbid) DatabaseName,
              t.objectid ObjectId,
              s.last_execution_time ExecutionTime,
              s.total_worker_time / 1000000.0 TotalWorkerTime,
              s.total_elapsed_time / 1000000.0 TotalElapsedTime,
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

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Statistics of all queries executed',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Creation time of the query',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'CreationTime';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Database Id where query is executed',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'DatabaseId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Database name where query is executed',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'DatabaseName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object Id of the query',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'ObjectId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Last execution time of the query',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'ExecutionTime';

go 

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Total worker time of the query in seconds',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'TotalWorkerTime';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Total elapsed time of the query in seconds',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'TotalElapsedTime';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Execution count of the query',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'ExecutionCount';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Last logical reads of the query',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'LastLogicalReads';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Last logical writes of the query',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'LastLogicalWrites';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Last physical reads of the query',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'LastPhysicalReads';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Is the query encrypted',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'IsEncrypted';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Query text',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'QueryText';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Query plan in XML format',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsCachedQueries',
    @level2type = N'Column', @level2name = 'QueryPlanXml';

go

  

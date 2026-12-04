-- Statistics Tables
create view EchoSounder.StatisticsTables as
     select s.name [SchemaName],
            t.name [TableName],
            s.schema_id [SchemaId],
            t.object_id [TableId],
            Sum(case when ps.index_id IN (0, 1) then ps.row_count else 0 end) [RowCount],
            cast(sum(ps.reserved_page_count) as BigInt) * 8192 [TotalBytes],
            cast(sum(ps.used_page_count) as BigInt) * 8192 [UsedBytes],
            cast((sum(ps.reserved_page_count) - sum(ps.used_page_count)) as BigInt) * 8192 [UnusedBytes]
       from sys.dm_db_partition_stats ps
       join sys.tables t on ps.object_id = t.object_id
       join sys.schemas s on t.schema_id = s.schema_id
      where t.is_ms_shipped = 0
   group by s.schema_id,
            t.object_id,
            s.name, 
            t.name;

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Statistics of all user tables',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Schema where table is defined',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'SchemaName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Schema Id where table is defined',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'SchemaId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Table name',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'TableName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Table Id',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'TableId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Number of rows in the table',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'RowCount';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Total size of the table in bytes',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'TotalBytes';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Used size of the table in bytes',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'UsedBytes';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Unused size of the table in bytes',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsTables',
    @level2type = N'Column', @level2name = 'UnusedBytes';

go

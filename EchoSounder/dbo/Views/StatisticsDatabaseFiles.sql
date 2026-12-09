-- Statistics Files
create view EchoSounder.StatisticsDatabaseFiles as 
     select database_id DatabaseId,
            DB_NAME(database_id) DatabaseName,
            type_desc FileType,
            sum(cast(size as BigInt)) * 8192 SizeBytes
       from sys.master_files
   group by database_id,
            type_desc;

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Database files statistics',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsDatabaseFiles';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Database Id',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsDatabaseFiles',
    @level2type = N'Column', @level2name = 'DatabaseId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Database name',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsDatabaseFiles',
    @level2type = N'Column', @level2name = 'DatabaseName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'File type (ROWS, LOG, ...)',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsDatabaseFiles',
    @level2type = N'Column', @level2name = 'FileType';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Total size of files in bytes',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'StatisticsDatabaseFiles',
    @level2type = N'Column', @level2name = 'SizeBytes';

go


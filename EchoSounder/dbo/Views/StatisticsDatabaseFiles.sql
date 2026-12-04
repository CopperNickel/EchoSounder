-- Statistics Files
create view EchoSounder.StatisticsDatabaseFiles as 
     select database_id DatabaseId,
            DB_NAME(database_id) DatabaseName,
            type_desc FileType,
            cast(Sum(size) as BigInt) * 8192 SizeBytes
       from sys.master_files
   group by database_id,
            type_desc;

go

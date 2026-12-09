-- To obtain locked records from the table put
--  1. If LockedRecordKey is not empty:
-- 
--  select *
--    from dbo.MyTable with (nolock) -- Put right table name 
--   where %%lockres%% = '(' + 'a1b2c3d4e5f6' + )' -- Put LockedRecordKey here
-- 
--  2. If LockedRecordPhysicalKey is not empty:
-- 
--  select *
--    from [MyTable] with (nolock) -- Put right table name 
--   where sys.fn_PhysLocFormatter(%%physloc%%) = '(' + '1:5117:4' + )' -- Put LockedRecordPhysicalKey here;
--
create view [EchoSounder].[DynamicTableRecordLocks] as
    select Db_Name(dt.resource_database_id) DatabaseName,
           dt.resource_database_id          DatabaseId,
           dt.request_mode                  RequestMode,
           dt.request_status                RequestStatus,
           dt.request_session_id            SessionId,
           object_name(p.object_id)         TableName,
           p.object_id                      TableId,
           i.name                           IndexName,
           i.index_id                       IndexId,
           dt.resource_type                 ResourceType,
           case
               when dt.resource_type = 'KEY' then trim(dt.resource_description)
               else null
           end LockedRecordKey,
           case
               when dt.resource_type = 'RID' then trim(dt.resource_description)
               else null
           end LockedRecordPhysicalKey
      from sys.dm_tran_locks dt
      join sys.partitions p on p.hobt_id = dt.resource_associated_entity_id
      join sys.indexes i on i.object_id = p.object_id and i.index_id  = p.index_id
     where dt.resource_type in ('KEY', 'RID');

go
  

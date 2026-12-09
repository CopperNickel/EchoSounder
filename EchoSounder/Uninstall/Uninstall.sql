print N'EchoSounder is uninstalling...';

go

print N'Removing EchoSounder objects...';

go

declare @schema sysname = N'EchoSounder';
declare @sql nvarchar(max) = N'';

select @sql += N'DROP ' +
         case o.type
           when 'P'  then 'PROCEDURE'
           when 'V'  then 'VIEW'
           when 'FN' then 'FUNCTION'
           when 'IF' then 'FUNCTION'
           when 'TF' then 'FUNCTION'
         end + N' ' + QUOTENAME(s.name) + N'.' + QUOTENAME(o.name) + N';' + char(10)
  from sys.objects o
  join sys.schemas s on s.schema_id = o.schema_id
 where s.name = @schema
   and o.type in ('P','V','FN','IF','TF');

exec sp_executesql @sql;

if SCHEMA_ID(@schema) is not null
   exec(N'DROP SCHEMA ' + N'[EchoSounder]');

go

print N'EchoSounder is uninstalled';

go 
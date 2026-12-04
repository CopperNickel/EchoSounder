-- Direct dependencies
create function EchoSounder.DirectDependencies
(
   @ObjectId int
)
returns table
return (
   select OBJECT_SCHEMA_NAME(d.referencing_id) SchemaName,
          o.schema_id                          SchemaId,
          OBJECT_NAME(d.referencing_id)        ObjectName,
          d.referencing_id                     ObjectId,
          c.name                               ColumnName,
          d.referenced_minor_id                ColumnId,
          o.type_desc                          TypeName,
          o.type                               TypeId  
     from sys.sql_expression_dependencies d
     join sys.objects o on o.object_id = d.referencing_id
left join sys.columns c on c.object_id = d.referenced_id and c.column_id = d.referenced_minor_id
    where d.referenced_id = @ObjectId);

go
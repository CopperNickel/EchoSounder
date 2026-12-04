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

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Direct dependencies of an object',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object Id to find dependencies for',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Parameter', @level2name = '@ObjectId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Schema where object is defined',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'SchemaName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Schema Id where object is defined',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'SchemaId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object name',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'ObjectName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object Id',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'ObjectId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Column name (if any)',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'ColumnName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Column Id (if any)',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'ColumnId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object type name',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'TypeName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object type Id',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'Function', @level1name = 'DirectDependencies',
    @level2type = N'Column', @level2name = 'TypeId';

go
-- Source codes
create view EchoSounder.SourceCodes as
 select OBJECT_SCHEMA_NAME(m.object_id) SchemaName,
        o.schema_id                     SchemaId, 
        OBJECT_NAME(m.object_id)        ObjectName,
        m.object_id                     ObjectId,
        o.type_desc                     TypeName,
        o.type AS                       TypeId,
        cast(null AS sysname)           ColumnName,
        cast(null AS int)               ColumnId,
        cast(null AS sysname)           ParentName,
        cast(null AS int)               ParentId,
        definition                      SourceCode
   from sys.sql_modules m
   join sys.objects o on o.object_id = m.object_id

  union all

 select OBJECT_SCHEMA_NAME(dc.parent_object_id),
        dc.schema_id,
        dc.name ObjectName,
        dc.object_id ObjectId,
        'DEFAULT_CONSTRAINT' TypeName,
        'D' TypeId,
        COL_NAME(dc.parent_object_id, dc.parent_column_id),
        dc.parent_column_id,
        OBJECT_NAME(dc.parent_object_id),
        dc.parent_object_id ParentId,
        definition
   from sys.default_constraints AS dc

  union all

 select OBJECT_SCHEMA_NAME(cc.object_id),
        o.schema_id,
        cast(null as sysname),
        cast(null as int),
        'COMPUTED_COLUMN',
        'CC',
        cc.name,
        cc.column_id,
        OBJECT_NAME(cc.object_id),
        cc.object_id, 
        definition
   from sys.computed_columns cc
   join sys.objects o on o.object_id = cc.object_id 

  union all

 select OBJECT_SCHEMA_NAME(ck.parent_object_id),
        ck.schema_id,
        ck.name,
        ck.object_id,
        'CHECK_CONSTRAINT',
        'C', 
        COL_NAME(ck.parent_object_id, ck.parent_column_id),
        ck.parent_column_id,
        OBJECT_NAME(ck.parent_object_id),
        ck.parent_object_id,
        definition
   from sys.check_constraints AS ck;

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'all source codes of objects',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes';

go 

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Schema where object is defined',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'SchemaName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Schema Id where object is defined',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'SchemaId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object name',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'ObjectName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object Id',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'ObjectId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object type name',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'TypeName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object type Id',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'TypeId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Column name (if any)',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'ColumnName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Column Id (if any)',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'ColumnId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Parent object name (if any)',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'ParentName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Parent object Id (if any)',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'ParentId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Source code of the object',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'SourceCodes',
    @level2type = N'Column', @level2name = 'SourceCode';

go

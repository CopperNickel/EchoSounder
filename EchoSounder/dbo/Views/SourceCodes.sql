-- Source codes
create view EchoSounder.SourceCodes as
 select OBJECT_SCHEMA_NAME(m.object_id) SchemaName,
        o.schema_id                     SchemaId, 
        OBJECT_NAME(m.object_id)        ObjectName,
        m.object_id                     ObjectId,
        o.type_desc                     TypeName,
        o.type AS                       TypeId,
        CAST(NULL AS sysname)           ColumnName,
        CAST(NULL AS Int)               ColumnId,
        CAST(NULL AS sysname)           ParentName,
        CAST(NULL AS Int)               ParentId,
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
        CAST(NULL as sysname),
        CAST(NULL as int),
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
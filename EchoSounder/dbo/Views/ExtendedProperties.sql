create view EchoSounder.ExtendedProperties as 
 select cast(e.class_desc AS nvarchar(60)) collate DATABASE_DEFAULT ClassName,
        e.class                                                     ClassId,
        cast(null as sysname)                                       SchemaName,
        cast(null AS int)                                           SchemaId,
        cast(DB_NAME() AS sysname) collate DATABASE_DEFAULT         MajorName,
        e.major_id                                                  MajorId,
        cast(null AS sysname)                                       MinorName,
        e.minor_id                                                  MinorId,                                                       
        e.name collate DATABASE_DEFAULT                             PropertyName,
        e.value                                                     PropertyValue
   from sys.extended_properties e
  where e.class = 0

  union all -- 1: objects

 select e.class_desc collate DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) collate DATABASE_DEFAULT,
        o.schema_id,
        o.name collate DATABASE_DEFAULT, 
        o.object_id,
        cast(null AS sysname),
        cast(0 AS int),
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.objects o on e.class = 1 AND e.minor_id = 0 AND o.object_id = e.major_id

  union all -- 1: columns

 select 'COLUMN' collate DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) collate DATABASE_DEFAULT,
        o.schema_id,
        o.name collate DATABASE_DEFAULT,
        o.object_id,
        c.name collate DATABASE_DEFAULT,
        c.column_id,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.objects o on e.class = 1 AND e.minor_id > 0 AND o.object_id = e.major_id
   join sys.columns c on c.object_id = e.major_id AND c.column_id = e.minor_id

  union all -- 2: parameters

 select e.class_desc collate DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) collate DATABASE_DEFAULT,
        o.schema_id,
        o.name collate DATABASE_DEFAULT,
        o.object_id,
        p.name collate DATABASE_DEFAULT,
        p.parameter_id,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.objects o on e.class = 2 AND o.object_id = e.major_id
   join sys.parameters p on p.object_id = e.major_id AND p.parameter_id = e.minor_id

  union all -- 3: schemas

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        s.name collate DATABASE_DEFAULT,
        s.schema_id,
        s.name collate DATABASE_DEFAULT, 
        s.schema_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.schemas s on e.class = 3 AND s.schema_id = e.major_id

  union all -- 4: database principals

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        p.name collate DATABASE_DEFAULT, 
        p.principal_id, 
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.database_principals p on e.class = 4 AND p.principal_id = e.major_id

  union all -- 5: assemblies

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        a.name collate DATABASE_DEFAULT, 
        a.assembly_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.assemblies a on e.class = 5 AND a.assembly_id = e.major_id

  union all -- 6: types

 select e.class_desc collate DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(t.schema_id) collate DATABASE_DEFAULT,
        t.schema_id,
        t.name collate DATABASE_DEFAULT,
        t.user_type_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT,
        e.value
   from sys.extended_properties e
   join sys.types t on e.class = 6 AND t.user_type_id = e.major_id

  union all -- 7: indexes

 select e.class_desc collate DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) collate DATABASE_DEFAULT,
        o.schema_id,
        o.name collate DATABASE_DEFAULT,
        o.object_id,
        i.name collate DATABASE_DEFAULT,
        i.index_id,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
      join sys.objects o on e.class = 7 AND o.object_id = e.major_id
      join sys.indexes i on i.object_id = e.major_id AND i.index_id = e.minor_id

    union all -- 8: user-defined table type columns

   select e.class_desc collate DATABASE_DEFAULT,
          e.class,
          SCHEMA_NAME(tt.schema_id) collate DATABASE_DEFAULT,
          tt.schema_id,
          tt.name collate DATABASE_DEFAULT,
          tt.type_table_object_id,
          c.name collate DATABASE_DEFAULT,
          c.column_id,
          e.name collate DATABASE_DEFAULT,
          e.value
     from sys.extended_properties e
     join sys.table_types tt on e.class = 8 AND tt.type_table_object_id = e.major_id
     join sys.columns c on c.object_id = tt.type_table_object_id AND c.column_id = e.minor_id

    union all -- 10: XML schema collections

   select e.class_desc collate DATABASE_DEFAULT,
          e.class,
          SCHEMA_NAME(x.schema_id) collate DATABASE_DEFAULT,
          x.schema_id,
          x.name collate DATABASE_DEFAULT,
          x.xml_collection_id,
          null,
          0,
          e.name collate DATABASE_DEFAULT,
          e.value
     from sys.extended_properties e
     join sys.xml_schema_collections x on e.class = 10 AND x.xml_collection_id = e.major_id

  union all -- 15: message types

 select e.class_desc collate DATABASE_DEFAULT,
        e.class,
        null,
        0,
        m.name collate DATABASE_DEFAULT,
        m.message_type_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT,
        e.value
   from sys.extended_properties e
   join sys.service_message_types m on e.class = 15 AND m.message_type_id = e.major_id

  union all -- 16: service contracts

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class, 
        null,
        0,
        c.name collate DATABASE_DEFAULT, 
        c.service_contract_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.service_contracts c on e.class = 16 AND c.service_contract_id = e.major_id

  union all -- 17: services

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        s.name collate DATABASE_DEFAULT, 
        s.service_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.services s on e.class = 17 AND s.service_id = e.major_id

  union all -- 18: remote service bindings

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        r.name collate DATABASE_DEFAULT, 
        r.remote_service_binding_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.remote_service_bindings r on e.class = 18 AND r.remote_service_binding_id = e.major_id

  union all -- 19: routes

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        r.name collate DATABASE_DEFAULT, 
        r.route_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.routes r on e.class = 19 AND r.route_id = e.major_id

  union all -- 20: dataspaces

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        d.name collate DATABASE_DEFAULT, 
        d.data_space_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.data_spaces d on e.class = 20 AND d.data_space_id = e.major_id

  union all -- 21: partition functions

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        f.name collate DATABASE_DEFAULT, 
        f.function_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.partition_functions f on e.class = 21 AND f.function_id = e.major_id

  union all -- 22: database files

 select e.class_desc collate DATABASE_DEFAULT, 
        e.class,
        null,
        0,
        f.name collate DATABASE_DEFAULT, 
        f.file_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT, 
        e.value
   from sys.extended_properties e
   join sys.database_files f on e.class = 22 AND f.file_id = e.major_id

  union all -- 27: plan guides

 select e.class_desc collate DATABASE_DEFAULT,
        e.class,
        null,
        0,
        g.name collate DATABASE_DEFAULT,
        g.plan_guide_id,
        null,
        0,
        e.name collate DATABASE_DEFAULT,
        e.value
   from sys.extended_properties e
   join sys.plan_guides g on e.class = 27 AND g.plan_guide_id = e.major_id;

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'all Extended Properties collected',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Class of the object which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'ClassName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Id of the object class which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'ClassId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Name of the schema of the object which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'SchemaName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Id of the schema of the object which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'SchemaId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Name of the object which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'MajorName';

go 

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Id of the object which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'MajorId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Name of the sub-object which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'MinorName';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Id of the sub-object which has the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'MinorId';

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Name of the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'PropertyName';

go 

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Value of the property',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedProperties',
    @level2type = N'Column', @level2name = 'PropertyValue';

go
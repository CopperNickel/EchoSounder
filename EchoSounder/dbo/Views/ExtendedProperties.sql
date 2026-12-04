CREATE VIEW EchoSounder.ExtendedProperties AS 
 SELECT CAST(e.class_desc AS nvarchar(60)) COLLATE DATABASE_DEFAULT ClassName,
        e.class                                                     ClassId,
        CAST(NULL AS sysname)                                       SchemaName,
        CAST(NULL AS Int)                                           SchemaId,
        CAST(DB_NAME() AS sysname) COLLATE DATABASE_DEFAULT         MajorName,
        CAST(DB_ID() AS INT)                                        MajorId,
        CAST(NULL AS sysname)                                       MinorName,
        e.minor_id                                                  MinorId,                                                       
        e.name COLLATE DATABASE_DEFAULT                             PropertyName,
        e.value                                                     PropertyValue
   FROM sys.extended_properties e
  WHERE e.class = 0

  UNION ALL -- 1: objects

 SELECT e.class_desc COLLATE DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) COLLATE DATABASE_DEFAULT,
        o.schema_id,
        o.name COLLATE DATABASE_DEFAULT, 
        o.object_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.objects o ON e.class = 1 AND e.minor_id = 0 AND o.object_id = e.major_id

  UNION ALL -- 1: columns

 SELECT 'COLUMN' COLLATE DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) COLLATE DATABASE_DEFAULT,
        o.schema_id,
        o.name COLLATE DATABASE_DEFAULT,
        o.object_id,
        c.name COLLATE DATABASE_DEFAULT,
        c.column_id,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.objects o ON e.class = 1 AND e.minor_id > 0 AND o.object_id = e.major_id
   JOIN sys.columns c ON c.object_id = e.major_id AND c.column_id = e.minor_id

  UNION ALL -- 2: parameters

 SELECT e.class_desc COLLATE DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) COLLATE DATABASE_DEFAULT,
        o.schema_id,
        o.name COLLATE DATABASE_DEFAULT,
        o.object_id,
        p.name COLLATE DATABASE_DEFAULT,
        p.parameter_id,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.objects o ON e.class = 2 AND o.object_id = e.major_id
   JOIN sys.parameters p ON p.object_id = e.major_id AND p.parameter_id = e.minor_id

  UNION ALL -- 3: schemas

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        s.name COLLATE DATABASE_DEFAULT,
        s.schema_id,
        s.name COLLATE DATABASE_DEFAULT, 
        s.schema_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.schemas s ON e.class = 3 AND s.schema_id = e.major_id

  UNION ALL -- 4: database principals

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        p.name COLLATE DATABASE_DEFAULT, 
        p.principal_id, 
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.database_principals p ON e.class = 4 AND p.principal_id = e.major_id

  UNION ALL -- 5: assemblies

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        a.name COLLATE DATABASE_DEFAULT, 
        a.assembly_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.assemblies a ON e.class = 5 AND a.assembly_id = e.major_id

  UNION ALL -- 6: types

 SELECT e.class_desc COLLATE DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(t.schema_id) COLLATE DATABASE_DEFAULT,
        t.schema_id,
        t.name COLLATE DATABASE_DEFAULT, 
        t.system_type_id, -- <- ????
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.types t ON e.class = 6 AND t.user_type_id = e.major_id

  UNION ALL -- 7: indexes

 SELECT e.class_desc COLLATE DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(o.schema_id) COLLATE DATABASE_DEFAULT,
        o.schema_id,
        o.name COLLATE DATABASE_DEFAULT,
        o.object_id,
        i.name COLLATE DATABASE_DEFAULT,
        i.index_id,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.objects o ON e.class = 7 AND o.object_id = e.major_id
   JOIN sys.indexes i ON i.object_id = e.major_id AND i.index_id = e.minor_id

  UNION ALL -- 8: XML schema collections

 SELECT e.class_desc COLLATE DATABASE_DEFAULT,
        e.class,
        SCHEMA_NAME(x.schema_id) COLLATE DATABASE_DEFAULT,
        x.schema_id,
        x.name COLLATE DATABASE_DEFAULT,
        x.xml_collection_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.xml_schema_collections x ON e.class = 8 AND x.xml_collection_id = e.major_id

  UNION ALL -- 10: message types

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        m.name COLLATE DATABASE_DEFAULT, 
        m.message_type_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.service_message_types m ON e.class = 10 AND m.message_type_id = e.major_id

  UNION ALL -- 15: service contracts

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class, 
        NULL,
        0,
        c.name COLLATE DATABASE_DEFAULT, 
        c.service_contract_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.service_contracts c ON e.class = 15 AND c.service_contract_id = e.major_id

  UNION ALL -- 16: services

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        s.name COLLATE DATABASE_DEFAULT, 
        s.service_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.services s ON e.class = 16 AND s.service_id = e.major_id

  UNION ALL -- 17: remote service bindings

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        r.name COLLATE DATABASE_DEFAULT, 
        r.remote_service_binding_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.remote_service_bindings r ON e.class = 17 AND r.remote_service_binding_id = e.major_id

  UNION ALL -- 18: routes

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        r.name COLLATE DATABASE_DEFAULT, 
        r.route_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.routes r ON e.class = 18 AND r.route_id = e.major_id

  UNION ALL -- 19: dataspaces

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        d.name COLLATE DATABASE_DEFAULT, 
        d.data_space_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.data_spaces d ON e.class = 19 AND d.data_space_id = e.major_id

  UNION ALL -- 20: partition functions

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        f.name COLLATE DATABASE_DEFAULT, 
        f.function_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.partition_functions f ON e.class = 20 AND f.function_id = e.major_id

  UNION ALL -- 21: database files

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        f.name COLLATE DATABASE_DEFAULT, 
        f.file_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT, 
        e.value
   FROM sys.extended_properties e
   JOIN sys.database_files f ON e.class = 21 AND f.file_id = e.major_id

  UNION ALL -- 22: partition schemes

 SELECT e.class_desc COLLATE DATABASE_DEFAULT, 
        e.class,
        NULL,
        0,
        s.name COLLATE DATABASE_DEFAULT, 
        s.data_space_id,
        NULL,
        0,
        e.name COLLATE DATABASE_DEFAULT,  
        e.value
   FROM sys.extended_properties e
   JOIN sys.partition_schemes s ON e.class = 22 AND s.data_space_id = e.major_id;



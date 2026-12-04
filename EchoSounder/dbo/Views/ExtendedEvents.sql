-- Extended Events
create view EchoSounder.ExtendedEvents as 
     select module_guid as ModuleId,
            package_guid as PackageId,
            object_name as ObjectName,
            event_data as EventData,
            file_name as FileName,
            file_offset as FilleOffset,
            timestamp_utc as At
       from sys.fn_xe_file_target_read_file(N'*.xel', NULL, NULL, NULL);

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'All Extended Events collected',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents';

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Module where event happened',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents',
    @level2type = N'Column', @level2name = 'ModuleId';

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Package where event happened',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents',
    @level2type = N'Column', @level2name = 'PackageId';

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Object which fires the event',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents',
    @level2type = N'Column', @level2name = 'ObjectName';

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Event data (if any) in arbitrary format',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents',
    @level2type = N'Column', @level2name = 'EventData';

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'File name to where event is written',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents',
    @level2type = N'Column', @level2name = 'FileName';

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Offset of the event in the file name to where event is written',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents',
    @level2type = N'Column', @level2name = 'FilleOffset';

GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Time (UTC) when the event is fired',
    @level0type = N'Schema', @level0name = 'EchoSounder',
    @level1type = N'View', @level1name = 'ExtendedEvents',
    @level2type = N'Column', @level2name = 'At';

GO


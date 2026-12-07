create procedure EchoSounder.SetDescription
    @value   nvarchar(3750),
    @schema  sysname,
    @object  sysname,
    @column  sysname = null,
    @type    nvarchar(60) = N'VIEW',   -- TABLE, VIEW, PROCEDURE, FUNCTION...
    @minorType nvarchar(60) = N'COLUMN'
as
begin
    set nocount on;

    declare @exists bit = 0;

    if @column is null
        select @exists = 1
          from sys.fn_listextendedproperty(N'MS_Description', N'SCHEMA', @schema, @type, @object, null, null);
    else
        select @exists = 1
          from sys.fn_listextendedproperty(N'MS_Description', N'SCHEMA', @schema, @type, @object, N'COLUMN', @column);

    if @exists = 1
    begin
        if @value is null 
        begin
            if @column is null
                exec sp_dropextendedproperty N'MS_Description',
                     N'SCHEMA', @schema, @type, @object;
            else
                exec sp_dropextendedproperty N'MS_Description',
                     N'SCHEMA', @schema, @type, @object, @minorType, @column;
        end
        else if @column is null
            exec sp_updateextendedproperty N'MS_Description', @value,
                 N'SCHEMA', @schema, @type, @object;
        else
            exec sp_updateextendedproperty N'MS_Description', @value,
                 N'SCHEMA', @schema, @type, @object, @minorType, @column;
    end
    else
    begin
        if @column is null
            exec sp_addextendedproperty N'MS_Description', @value,
                 N'SCHEMA', @schema, @type, @object;
        else
            exec sp_addextendedproperty N'MS_Description', @value,
                 N'SCHEMA', @schema, @type, @object, @minorType, @column;
    end
end;

go
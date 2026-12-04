create schema EchoSounder;

go

exec sp_addextendedproperty 
    @name = N'MS_Description', @value = 'Schema for Echo Sounder',
    @level0type = N'Schema', @level0name = 'EchoSounder';

go
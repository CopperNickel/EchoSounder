create view [EchoSounder].[StatisticsExtendedEventsSessions] as
    select s.name SessionName,
           s.event_session_id SessionId,
           s.event_retention_mode RetentionMode,
           s.startup_state StartupState,
           f.value FileName
      from sys.server_event_sessions s
      join sys.server_event_session_fields f on s.event_session_id = f.event_session_id and f.name = 'filename';

go

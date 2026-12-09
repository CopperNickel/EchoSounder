create view [EchoSounder].[DynamicTransactionLocks] as
  select distinct
         dt.resource_database_id          DatabaseId,
         Db_Name(dt.resource_database_id) DatabaseName,
         at.transaction_id                TransactionId,
         at.name                          TransactionName,
         at.transaction_begin_time        TransactionStartTimeUtc,
         o.object_id                      LockedObjectId,
         o.name                           LockedObjectName,
         dt.request_mode                  RequestMode,
         dt.request_status                RequestStatus,
         dt.request_session_id            SessionId,
         ss.login_name                    LoginName,
         ss.host_process_id               HostProcessId,
         ss.host_name                     HostProcessName,
         ss.deadlock_priority             DeadlockPriority
    from sys.dm_tran_locks dt
         join sys.objects o on o.object_id = dt.resource_associated_entity_id
         join sys.dm_exec_sessions ss on ss.session_id = dt.request_session_id
         left join sys.dm_tran_active_transactions at on at.transaction_id = dt.request_owner_id and dt.request_owner_type = 'TRANSACTION'
   where dt.resource_type = 'OBJECT';

go


  

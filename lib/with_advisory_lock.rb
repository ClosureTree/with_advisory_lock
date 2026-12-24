# frozen_string_literal: true

require 'with_advisory_lock/version'
require 'active_support'
require 'active_support/concern'

module WithAdvisoryLock
  autoload :Concern, 'with_advisory_lock/concern'
  autoload :Result, 'with_advisory_lock/result'
  autoload :LockStackItem, 'with_advisory_lock/lock_stack_item'

  # Modules for adapter injection
  autoload :CoreAdvisory, 'with_advisory_lock/core_advisory'
  autoload :PostgreSQLAdvisory, 'with_advisory_lock/postgresql_advisory'
  autoload :MySQLAdvisory, 'with_advisory_lock/mysql_advisory'

  autoload :FailedToAcquireLock, 'with_advisory_lock/failed_to_acquire_lock'
end

ActiveSupport.on_load :active_record do
  require 'active_record/connection_adapters/abstract_adapter'
  ActiveRecord::Base.include WithAdvisoryLock::Concern
end

ActiveSupport.on_load :active_record_postgresqladapter do
  prepend WithAdvisoryLock::CoreAdvisory
  prepend WithAdvisoryLock::PostgreSQLAdvisory
end

%i[active_record_mysql2adapter active_record_trilogyadapter].each do |hook|
  ActiveSupport.on_load hook do
    prepend WithAdvisoryLock::CoreAdvisory
    prepend WithAdvisoryLock::MySQLAdvisory
  end
end

# Terminate all other connections to the current environment's database.
# Run this before db:drop when something else (server, GUI client) is connected.
#
# Usage: bin/rails db:terminate_connections
# Then:  bin/rails db:drop db:create db:schema:load
#
namespace :db do
  desc "Terminate other connections to the database (so db:drop can run)"
  task terminate_connections: :environment do
    db_name = ActiveRecord::Base.connection_db_config.configuration_hash[:database]
    result = ActiveRecord::Base.connection.execute(<<~SQL)
      SELECT pg_terminate_backend(pid)
      FROM pg_stat_activity
      WHERE datname = '#{db_name}'
        AND pid <> pg_backend_pid();
    SQL
    puts "Terminated other connections to #{db_name}. You can run db:drop now."
  end
end

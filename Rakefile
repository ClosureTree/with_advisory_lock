# frozen_string_literal: true

require 'bundler/gem_tasks'

require 'yard'
YARD::Rake::YardocTask.new do |t|
  t.files = ['lib/**/*.rb', 'README.md']
end

desc 'Run the suite with padded_cell'
task :test do
  sh 'bundle', 'exec', 'padded_cell', '-j', '1', *Array(ENV['TEST'])
end

task default: :test

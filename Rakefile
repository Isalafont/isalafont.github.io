require "bridgetown"

Bridgetown.load_tasks

task default: :deploy

desc "Build the site for deployment"
task deploy: [:clean, "frontend:build"] do
  Bridgetown::Commands::Build.start
end

desc "Delete the built files"
task :clean do
  Bridgetown::Commands::Clean.start
end

namespace :frontend do
  desc "Build the CSS and JavaScript"
  task :build do
    sh "npm run esbuild"
  end

  desc "Rebuild the CSS and JavaScript on every change"
  task :dev do
    sh "npm run esbuild-dev"
  rescue Interrupt
    # Normal shutdown of the development server
  end
end

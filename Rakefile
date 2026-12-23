require "bridgetown"

Bridgetown.load_tasks

task default: :deploy

desc "Construire le site pour la mise en ligne"
task deploy: [:clean, "frontend:build"] do
  Bridgetown::Commands::Build.start
end

desc "Supprimer les fichiers construits"
task :clean do
  Bridgetown::Commands::Clean.start
end

namespace :frontend do
  desc "Construire le CSS et le JavaScript"
  task :build do
    sh "npm run esbuild"
  end

  desc "Reconstruire le CSS et le JavaScript à chaque modification"
  task :dev do
    sh "npm run esbuild-dev"
  rescue Interrupt
    # Arrêt normal du serveur de développement
  end
end

# frozen_string_literal: true

require_relative "lib/simple_english"

Gem::Specification.new do |spec|
  spec.name = "simple_english"
  spec.version = SimpleEnglish::VERSION
  spec.authors = ["TonyCTHsu"]
  spec.summary = "Lint Markdown prose and code comments with plain English rules"
  spec.description = "Lints Markdown prose and code comments with pattern " \
    "and counting rules."
  spec.homepage = "https://github.com/TonyCTHsu/simple-english"
  # Platform gems embed the native engine, so they carry its licenses.
  # Local builds without the engine stay MIT only.
  spec.licenses = if ENV.key?("SIMPLE_ENGLISH_GEM_PLATFORM")
    ["MIT", "LGPL-2.1-only", "Apache-2.0", "GPL-2.0-only"]
  else
    ["MIT"]
  end
  spec.platform = ENV.fetch("SIMPLE_ENGLISH_GEM_PLATFORM", Gem::Platform::RUBY)
  # The plain build has no engine, so the installer learns at gem
  # install time rather than at the first failed lint.
  spec.post_install_message = if ENV.key?("SIMPLE_ENGLISH_GEM_PLATFORM")
    nil
  else
    "This plain gem carries no lint engine: your platform has no " \
      "binary build. Set SE_LANGUAGETOOL_EXECUTABLE to a " \
      "languagetool-server binary you built, or install on a " \
      "supported platform (x86_64 or aarch64 Linux, arm64 macOS)."
  end
  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => spec.homepage,
    "changelog_uri" => "#{spec.homepage}/blob/v#{spec.version}/CHANGELOG.md"
  }

  spec.files = Dir["lib/**/*.rb"] + Dir["libexec/**/*"] + Dir["rules/*.xml"] +
    Dir["licenses/**/*"] +
    ["bin/se", "LICENSE", "THIRD_PARTY_NOTICES.md", "README.md", "docs/RULES.md"]
  spec.bindir = "bin"
  spec.executables = ["se"]

  spec.add_runtime_dependency "tree_sitter_language_pack", ">= 1.20", "< 3.0"
  spec.add_runtime_dependency "thor", "~> 1.0"

  # rake runs the test and lint tasks.
  spec.add_development_dependency "rake", "~> 13.0"
  # minitest runs the tests. The bundled gem alone is not enough:
  # `bundle exec` cannot require a bundled gem the lockfile omits.
  spec.add_development_dependency "minitest", "~> 6.0"
  # minitest-mock restores `Object#stub` after minitest 6 dropped it.
  spec.add_development_dependency "minitest-mock", "~> 5.27"
  # json_schemer validates the Cursor plugin against the vendored
  # Agent Plugins schema (draft 2020-12).
  spec.add_development_dependency "json_schemer", "~> 2.4"

  # Bundled gems the suite requires under `bundle exec`: the require
  # shim refuses bundled gems that the lockfile omits.
  spec.add_development_dependency "json"
  spec.add_development_dependency "rexml"
end

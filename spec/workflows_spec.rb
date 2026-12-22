# frozen_string_literal: true

require 'spec_helper'

# The subject is the repository's workflow files, not a Ruby class.
RSpec.describe 'GitHub workflows' do # rubocop:disable RSpec/DescribeClass
  Dir[File.expand_path('../.github/workflows/*.yml', __dir__)].each do |path|
    it "pins every action in #{File.basename(path)} to a commit SHA" do
      # Local and reusable workflows are not actions.
      actions = File.readlines(path, chomp: true).grep(/\buses:/).grep_v(%r{\.github/workflows/})

      expect(actions).to all(match(%r{uses: [\w./-]+@\h{40} # v\d+\.\d+\.\d+\z}))
    end
  end
end

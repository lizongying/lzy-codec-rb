# frozen_string_literal: true

require 'bundler/setup'
require_relative '../lib/lzy_codec'

RSpec.configure do |config|
  # 启用颜色输出
  config.color_mode = :on

  # 失败时详细输出
  config.fail_fast = false
  config.disable_monkey_patching!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
end
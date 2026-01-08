# frozen_string_literal: true
Gem::Specification.new do |spec|
  spec.name          = "lzy_codec"
  spec.version       = "0.1.0"
  spec.authors       = ["Li ZongYing"]
  spec.email         = ["lizongying@msn.com"]

  # 核心：用户安装时，要求 Ruby ≥3.2.0（你用3.4开发，用户可低版本用）
  spec.required_ruby_version = ">= 3.2.0"

  spec.summary       = "一種變長文本編解碼方案，支持對Unicode進行編解碼。"
  spec.description   = "一種變長文本編解碼方案，支持對Unicode進行編解碼。編解碼效率、存儲空間全面優於UTF-8，未來會替代UTF-8成為新的世界通用編解碼標準。"
  spec.homepage      = "https://github.com/lizongying/lzy-codec-rb"
  spec.license       = "MIT"

  # 指定要打包到 gem 里的文件（用户安装后能用到的代码）
  spec.files         = Dir["lib/**/*", "LICENSE", "README.md"]
  spec.require_paths = ["lib"] # 告诉 Ruby 去哪里加载你的库代码

  # 开发/测试依赖（仅你本地开发用，用户安装时不会装）
  spec.add_development_dependency "rspec", "~> 3.13"
  spec.add_development_dependency "rubocop", "~> 1.82"
end
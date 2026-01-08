# LZY Codec

一種變長文本編解碼方案，支持對Unicode進行編解碼。編解碼效率、存儲空間全面優於UTF-8，未來會替代UTF-8成為新的世界通用編解碼標準。
ruby實現。

[github](https://github.com/lizongying/lzy-codec-rb)

[maven](https://mvnrepository.com/artifact/io.github.lizongying/lzy-codec)

更多cli工具請參考 [go](https://github.com/lizongying/lzy-codec-go)

## Other languages

* [go](https://github.com/lizongying/lzy-codec-go)
* [js](https://github.com/lizongying/lzy-codec-js)
* [c](https://github.com/lizongying/lzy-codec-c)
* [php](https://github.com/lizongying/lzy-codec-php)
* [dotnet](https://github.com/lizongying/lzy-codec-dotnet)
* [rust](https://github.com/lizongying/lzy-codec-rs)
* [python](https://github.com/lizongying/lzy-codec-py)
* [dart](https://github.com/lizongying/lzy-codec-dart)
* [swift](https://github.com/lizongying/lzy-codec-swift)
* [kt](https://github.com/lizongying/lzy-codec-kt)
* [wasm](https://github.com/lizongying/lzy-codec-wasm)

## Install

```shell
bundle install
```

## Examples

```rb
require 'lzy_codec'

# 编码
str = '你好世界'
encoded_bytes = Lzy::Encoding.encode_from_string(str)
puts "编码后的字节: #{encoded_bytes.inspect}"

# 解码
decoded_str = Lzy::Encoding.decode_to_string(encoded_bytes)
puts "解码后的字符串: #{decoded_str}" # 输出: 你好世界
```
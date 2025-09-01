## Features
一个简单的全局订阅事件，回调事件的库

## Getting started

TODO: List prerequisites and provide or point to information on how to
start using the package.

## Usage
```dart
/// 订阅
zqEvent.subscribe<String>('key', (param){
print('自定义触发事件回调key-1：$param');
});

zqEvent.subscribe<String>('key', (param){
print('自定义触发事件回调key-2：$param');
},index: 1);

/// 启动
zqEvent.fire('key','帅的掉渣');

```

## Additional information

TODO: Tell users more about the package: where to find more information, how to
contribute to the package, how to file issues, what response they can expect
from the package authors, and more.

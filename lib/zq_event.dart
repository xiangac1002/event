
typedef _EventBlock<T> = void Function(T param);

/// 事件包装类
class _EventWrapper<T> {
  final int index;
  final _EventBlock<T> callback;
  _EventWrapper(this.index, this.callback);
  /// 进行类型检测，如果subscribe和fire的类型不一致，则不会进行回调
  void invokeIfTypeMatches<U>(U param) {
    if (U == T) {
      callback(param as T);
    }
  }

  @override
  String toString() {
    return '_EventWrapper{index: $index, callback: $callback}';
  }
}

class _Event {
  Map<String, List<_EventWrapper<dynamic>>> _eventMap = {};
  Map<String, List<_EventWrapper<dynamic>>> get eventMap {
    return _eventMap;
  }
  /// 订阅事件
  /// @key key: 事件key
  /// @callBack callBack：事件回调
  /// @index index：同一个key下的callBack的索引；默认为0：表示当调用fire时，所有subscribe了当前key的事件都会回调。若想要指定，则需要传入index
  void subscribe<T>(String key,_EventBlock<T> callBack,{int index = 0}) {
    _eventMap[key] ??= [];
    _eventMap[key]!.add(_EventWrapper<T>(index, callBack));
  }

  /// 启动事件
  /// @key key: 事件key
  /// @param param：事件参数
  /// @index index：同一个key下的callBack的索引；默认为0：表示当调用fire时，所有subscribe了当前key的事件都会回调。若想要指定，则需要传入index
  void fire<T>(String key,T param,{int index = 0}) {
    final wrappers = _eventMap[key];
    if (wrappers == null) return;
    for (final wrapper in wrappers) {
      if (index == wrapper.index) {
        wrapper.invokeIfTypeMatches<T>(param);
      }
    }
  }

  /// 取消事件
  /// @key key: 事件key
  /// @index index：同一个key下的callBack的索引，会根据key和index进行精确取消事件
  /// @cancelAllKey cancelAllKey：是否取消key下的所有事件；默认为false，当设置为true时，index不生效
  void cancel(String key,{int index = 0,bool cancelAllKey = false}) {
    if (cancelAllKey) {
      _eventMap.remove(key);
      return;
    }
    List<_EventWrapper<dynamic>>? blocks = _eventMap[key];
    if (blocks == null) return;
    List<_EventWrapper<dynamic>> finalBlocks = blocks.where((event){
      return event.index != index;
    }).toList();
    _eventMap[key] = finalBlocks;
  }

  /// 取消所有事件
  void cancelAll() {
    _eventMap = {};
  }
}

final _Event zqEvent = _Event();

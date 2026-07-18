import 'dart:async';

class CountdownEngine {
  Timer? _timer;

  bool get isRunning => _timer != null;

  void start({required Duration interval, required void Function() onTick}) {
    _timer = Timer.periodic(interval, (_) => onTick());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  void restart({required Duration interval, required void Function() onTick}) {
    stop();
    start(interval: interval, onTick: onTick);
  }

  void dispose() {
    stop();
  }
}

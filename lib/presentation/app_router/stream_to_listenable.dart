
part of 'app_router.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// [Stream] a [Listenable]
class StreamToListenable extends ChangeNotifier {
  late final List<StreamSubscription> subscriptions;

  // -----------------------------------------------------
  StreamToListenable(List<Stream> streams) {
    subscriptions = [];
    for (var e in streams) {
      var s = e.asBroadcastStream().listen(_tt);
      subscriptions.add(s);
    }
    notifyListeners();
  }
  // -----------------------------------------------------
  @override
  void dispose() {
    for (var e in subscriptions) {
      e.cancel();
    }
    super.dispose();
  }
  // -----------------------------------------------------
  void _tt(dynamic event){
    notifyListeners();
    // print('StreamToListenable: $event');
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
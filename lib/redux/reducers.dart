import 'app_state.dart';
import 'actions.dart';

AppState appReducer(AppState state, dynamic action) {
  if (action is IncrementAction) {
    return AppState(state.counter + 1);
  } else if (action is DecrementAction) {
    return AppState(state.counter - 1);
  } else if (action is ResetAction) {
    return AppState(0);
  }
  return state;
}
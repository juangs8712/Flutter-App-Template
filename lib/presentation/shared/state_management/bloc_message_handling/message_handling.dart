
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


import '../../../app_router/app_router.dart';
import '../../usage_dialogs/usage_dialogs.dart';

part 'message_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Mixin para BLoC que permite limpiar mensajes en el estado.
/// Implementa el método [clearMessage] para borrar el mensaje actual.
mixin BlocMessageHandling<Event, State extends MessageState> on Bloc<Event, State> {
  void clearMessage();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Mixin para Cubit que provee un método para limpiar mensajes en el estado.
/// Llama a [emit] con el mensaje vacío y tipo [MessageType.none].
mixin CubitMessageHandling<State extends MessageState> on Cubit<State> {
  void clearMessage() => emit(
    state.copyWith(
      message: '',
      messageType: MessageType.none,
    ) as State,
  );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Crea un [BlocListener] que muestra un diálogo de error cuando el estado contiene un mensaje.
/// Después de mostrar el mensaje, limpia el mensaje usando el mixin correspondiente.
///
/// Uso:
///   createMessageListener`<MiBloc, MiEstado>()`;
BlocListener<B, S> createMessageListener<B extends BlocBase<S>, S extends MessageState>() {
  return BlocListener<B, S>(
    listenWhen: (previous, current) => current.message.isNotEmpty,
    listener: (context, state) {
      if (state.message.isNotEmpty) {

        // mostrar el mensage segun sea el caso
        switch (state.messageType) {
          case MessageType.error:
            UsageDialogs().showErrorDialog(message: state.message);
            break;

          case MessageType.warning:
            _showWarningDialog(state.message);
            break;

          default:
            UsageDialogs().showSnackbar(
              text: state.message,
              backgroundColor: Theme.of(AppRouter.context).colorScheme.tertiary,
            );
        }

        final provider = context.read<B>();

        if (provider is BlocMessageHandling) {
          (provider as BlocMessageHandling).clearMessage();
        } else if (provider is CubitMessageHandling) {
          (provider as CubitMessageHandling).clearMessage();
        }
      }
    },
  );
}
// -----------------------------------------------------
void _showWarningDialog(String message) {
  final context = AppRouter.context;

  UsageDialogs().showSimpleDialog(
    contentPadding: EdgeInsets.zero,
    title: const Row(
      children: [
        Icon(Icons.warning, color: Colors.orange),
        SizedBox(width: 8),
        Text('Warning'),
      ],
    ),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(),
        const SizedBox(height: 10),
        Text( message,  style: Theme.of(context).textTheme.bodyLarge, ),
      ],
    ),

    actions: [
      TextButton(
        onPressed: () => context.pop(),
        child: const Text('Done'),
      )
    ]
  );
}
// -----------------------------------------------------
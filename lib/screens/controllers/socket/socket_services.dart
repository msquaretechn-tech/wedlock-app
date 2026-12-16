import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:wedlock_application/app/data/APIEndpoints.dart';

import '../connectionController.dart';

class SocketService {
  late IO.Socket _socket;
  final ConnectionController connectionController = Get.put(ConnectionController());


  IO.Socket get socket => _socket;

  void initializeSocket(String token) {
    String serverUrl = Endpoints.baseUrl;

    _socket = IO.io(
      serverUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'token': token})
          .enableAutoConnect()
          .build(),
    );

    _socket.onConnect((_) => print('Connected to socket server'));
    _socket.onConnectError((data) => print('Connection Error socket: $data'));
    _socket.onError((data) => print('Error socket drona: $data'));
    _socket.onDisconnect((_) => print('Disconnected socket from server'));

    _socket.on('connection_Status', (data) {
      connectionController.connectionType.value = data['connectionType'];
      connectionController.connectionStatus.value = data['connection_status'];

    });


  }

  void disconnect() {
    _socket.disconnect();
  }
}

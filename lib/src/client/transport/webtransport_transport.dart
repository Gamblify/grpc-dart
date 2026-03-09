// Copyright (c) 2018, the gRPC project authors. Please see the AUTHORS file
// for details. All rights reserved.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import 'dart:async';

import 'package:web/web.dart';

import '../../shared/message.dart';
import '../call.dart';
import '../connection.dart';
import 'transport.dart';

class WebTransportTransportStream implements GrpcTransportStream {
  final WebTransport _webTransport;

  final StreamController<List<int>> _outgoingMessages = StreamController();

  WebTransportTransportStream(String url) : _webTransport = WebTransport(url) {
    _webTransport.createBidirectionalStream();
  }

  @override
  // TODO: implement incomingMessages
  Stream<GrpcMessage> get incomingMessages => throw UnimplementedError();

  @override
  // TODO: implement outgoingMessages
  StreamSink<List<int>> get outgoingMessages => throw UnimplementedError();

  @override
  Future<void> terminate() async {
    _webTransport.close();
  }
}

class WebTransportClientConnection implements ClientConnection {
  WebTransportClientConnection(Uri uri);

  @override
  // TODO: implement authority
  String get authority => throw UnimplementedError();

  @override
  void dispatchCall(ClientCall<dynamic, dynamic> call) {
    // TODO: implement dispatchCall
  }

  @override
  GrpcTransportStream makeRequest(
    String path,
    Duration? timeout,
    Map<String, String> metadata,
    ErrorHandler onRequestFailure, {
    required CallOptions callOptions,
  }) {
    // TODO: implement makeRequest
    throw UnimplementedError();
  }

  @override
  set onStateChanged(void Function(ConnectionState) cb) {
    // TODO: implement onStateChanged
  }

  @override
  // TODO: implement scheme
  String get scheme => throw UnimplementedError();

  @override
  Future<void> shutdown() {
    // TODO: implement shutdown
    throw UnimplementedError();
  }

  @override
  Future<void> terminate() {
    // TODO: implement terminate
    throw UnimplementedError();
  }
}

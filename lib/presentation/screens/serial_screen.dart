import 'package:flutter/material.dart';
import 'package:flutter_libserialport/flutter_libserialport.dart';

class SerialScreen extends StatefulWidget {
  const SerialScreen({super.key});

  @override
  State<SerialScreen> createState() => _SerialScreenState();
}

class _SerialScreenState extends State<SerialScreen> {
  List<String> _availablePorts = [];
  String? _selectedPort;
  bool _isConnected = false;
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<String> _receivedData = [];

  @override
  void initState() {
    super.initState();
    _getAvailablePorts();
  }

  void _getAvailablePorts() {
    setState(() {
      _availablePorts = SerialPort.availablePorts;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            children: [
              DropdownButton<String>(
                value: _selectedPort,
                hint: const Text('Select Port'),
                items: _availablePorts.map((port) {
                  return DropdownMenuItem(value: port, child: Text(port));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedPort = value;
                  });
                },
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () { /* Connect logic here */ },
                child: Text(_isConnected ? 'Disconnect' : 'Connect'),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _receivedData.length,
              itemBuilder: (context, index) {
                return Text(_receivedData[index]);
              },
            ),
          ),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    hintText: 'Send data',
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () { /* Send logic here */ },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
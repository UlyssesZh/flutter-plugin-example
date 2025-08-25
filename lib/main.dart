import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:async';

void main() {
	runApp(const MyApp());
}

class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return const MaterialApp(
			home: PathScreen(),
		);
	}
}

class PathScreen extends StatefulWidget {
	const PathScreen({super.key});

	@override
	State<PathScreen> createState() => _PathScreenState();
}

class _PathScreenState extends State<PathScreen> {
	String? _path;

	@override
	void initState() {
		super.initState();
		_loadPath();
	}

	Future<void> _loadPath() async {
		final dir = await getApplicationSupportDirectory();
		setState(() {
			_path = dir.path;
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: Center(
				child: Text(_path ?? 'Loading...'),
			),
		);
	}
}

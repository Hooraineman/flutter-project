import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:stitchflow/core/theme/app_theme.dart';

class ApiPracticePage extends StatefulWidget {
  const ApiPracticePage({super.key});

  @override
  State<ApiPracticePage> createState() => _ApiPracticePageState();
}

class _ApiPracticePageState extends State<ApiPracticePage> {
  bool loading = false;
  String result = 'Press a button to test an API request.';

  Future<void> getRequest() async {
    setState(() {
      loading = true;
      result = 'Fetching data...';
    });

    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          result = 'GET SUCCESSFUL\n\n'
              'Status Code: ${response.statusCode}\n\n'
              'ID: ${data['id']}\n'
              'Title: ${data['title']}\n\n'
              'Body: ${data['body']}';
        });
      } else {
        setState(() {
          result = 'GET Failed: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> postRequest() async {
    setState(() {
      loading = true;
      result = 'Sending data...';
    });

    try {
      final response = await http.post(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'title': 'StitchFlow API Practice',
          'body': 'This is a sample POST request.',
          'userId': 1,
        }),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);

        setState(() {
          result = 'POST SUCCESSFUL\n\n'
              'Status Code: ${response.statusCode}\n\n'
              'ID: ${data['id']}\n'
              'Title: ${data['title']}\n'
              'Body: ${data['body']}\n'
              'User ID: ${data['userId']}';
        });
      } else {
        setState(() {
          result = 'POST Failed: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('API Practice'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
                      FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: C.sd,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: loading ? null : getRequest,
              icon: const Icon(Icons.download),
              label: const Text('GET Request'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: C.sd,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: loading ? null : postRequest,
              icon: const Icon(Icons.upload),
              label: const Text('POST Request'),
            ),
          
            const SizedBox(height: 24),
            if (loading)
              const Center(child: CircularProgressIndicator()),
            const Text(
              'API Response:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(result),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
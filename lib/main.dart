import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaApi(),
    );//material app
  }//widget build
}


class PantallaApi extends StatefulWidget {
  const PantallaApi({super.key});//constructor

  @override
  State<PantallaApi> createState() => _PantallaApiState();
}

class _PantallaApiState extends State<PantallaApi> {
  List datos = [];
  final nombreCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  void cargarDatos() async {
    final res = await http.get(Uri.parse('https://dummyjson.com/users'));
    setState(() => datos = jsonDecode(res.body)['users']);
  }

  Future<void> agregarDato() async {
    if (nombreCtrl.text.isEmpty || emailCtrl.text.isEmpty) return;
    final res = await http.post(
      Uri.parse('https://dummyjson.com/users/add'),
      headers: {'Content-Type': 'application/json'},
      body: 
      json.encode({
        'firstName': nombreCtrl.text,
         'email': emailCtrl.text
         }),
    );

    final nuevoUsuario = json.decode(res.body);

    setState (() => datos.add(nuevoUsuario));

    nombreCtrl.clear();
    emailCtrl.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Usuario agregado correctamente')),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Usuarios"),
      ),//appbar
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: nombreCtrl,
                  decoration: InputDecoration(labelText: 'Nombre'),
                ),
                TextField(
                  controller: emailCtrl,
                  decoration: InputDecoration(labelText: 'Email'),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: 
                      ElevatedButton(
                        onPressed: cargarDatos, child: Text('Cargar'),
                       )
                    ),

                    SizedBox(width: 10),
                    
                    Expanded(child: 
                      ElevatedButton(
                        onPressed: agregarDato, child: Text('Agregar'),
                       )
                    ),
                  ],//row
                )
              ],//column
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: datos.length,
              itemBuilder: (context, i) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(datos[i]['firstName'][0]),
                  ),
                  title: Text(datos[i]['firstName']),
                  subtitle: Text(datos[i]['email']),
                );
              },
            ),
          )
        ],//padding
      )//column
    );//scaffold
  }
  
}
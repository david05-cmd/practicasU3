import 'package:flutter/material.dart';

class Pagina2 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

class Disenio extends State<Pagina2> {
  final _keyForm = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Validacion correo')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Form(
                    key: _keyForm,
                    child: TextFormField(
                      validator: (valor) {
                        if (valor == null || valor.isEmpty) {
                          return 'Ingresa un correo';
                        }
                        final expresion = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,}$',
                        );
                        if (!expresion.hasMatch(valor)) {
                          return 'Ingresa un correo valido';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Correo electronico',
                        hintText: 'Ingresa un correo electronico',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_keyForm.currentState?.validate() ?? false) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Correo valido')),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Ingresa los datos correctos'),
                            ),
                          );
                        }
                      },
                      child: Text('Aceptar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

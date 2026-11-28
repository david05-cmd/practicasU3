import 'package:flutter/material.dart';

class Inicio extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

class Disenio extends State<Inicio> {
  final _keyForm = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Validacion telefono')),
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
                          return 'Ingresa la edad';
                        }
                        final expresion = RegExp(r'^\+52\d{10}$');
                        if (!expresion.hasMatch(valor)) {
                          return 'Ingresa un dato numerico';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Numero telefonico',
                        hintText: 'Ingresa un numero telefonico',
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
                            SnackBar(content: Text('Numero valido')),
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

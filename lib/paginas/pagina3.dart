import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

class Disenio extends State<Pagina3> {
  final _keyForm = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Validacion Precios')),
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
                          return 'Ingresa un dato';
                        }
                        final expresion = RegExp(r'^\$\d+(\.\d{1,2})?$');
                        if (!expresion.hasMatch(valor)) {
                          return 'Ingresa un dato correcto';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Precios',
                        hintText: 'Ingresa un precio',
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
                            SnackBar(content: Text('Precio valido')),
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

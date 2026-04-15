import 'package:flutter/material.dart';

class ExtratoPage extends StatelessWidget {
  const ExtratoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: Column(
        children: [
          // 🔶 HEADER LARANJA
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFFFF6200),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(25),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),

                Text(
                  "Gabriela Santos",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Saldo disponível",
                  style: TextStyle(color: Colors.white70),
                ),

                SizedBox(height: 5),

                Text(
                  "R\$ 2.502,00",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 📄 LISTA DE TRANSAÇÕES
          Expanded(
            child: ListView(
              children: const [
                _item("Salário", "+ R\$ 2.000,00"),
                _item("Mercado", "- R\$ 150,00"),
                _item("Netflix", "- R\$ 39,90"),
                _item("Pix recebido", "+ R\$ 200,00"),
                _item("Uber", "- R\$ 25,00"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 ITEM DO EXTRATO
class _item extends StatelessWidget {
  final String titulo;
  final String valor;

  const _item(this.titulo, this.valor);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Colors.orange,
        child: Icon(Icons.attach_money, color: Colors.white),
      ),
      title: Text(titulo),
      trailing: Text(
        valor,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
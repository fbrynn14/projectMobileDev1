import 'package:flutter/material.dart';
import 'package:project1/ui/product_detail.dart';

class Produkform extends StatefulWidget {
  @override 
  _Produkformstate createState() => _Produkformstate();
}

class _Produkformstate extends State <Produkform> {

  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();


  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        child: Column(
          children: [
             _textboxkodeProduk(),
             _textboxnamaProduk(),
             _textboxHargaProduk(),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }


  _textboxkodeProduk() {
    return TextField(
      decoration: InputDecoration(labelText: 'Kode Produk'),
      controller: _kodeProdukTextboxController,
      );
  }

  _textboxnamaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: 'Nama Produk'),
      controller: _namaProdukTextboxController,
    );
  }

   _textboxHargaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: 'Harga Produk'),
      controller: _hargaProdukTextboxController,
    );
  }

  _tombolSimpan() {
    return ElevatedButton(
      child: Text('Simpan'), 
      onPressed: () {
        String kodeProduk = _kodeProdukTextboxController.text;
        String namaProduk = _namaProdukTextboxController.text;
        int hargaProduk = int.parse(_hargaProdukTextboxController.text);

        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              harga: hargaProduk,
            ),
          ),
        );
      });
  }
}
import 'package:flutter/material.dart';
import 'package:horoscope_guide/model/horoscope.dart';
import 'package:horoscope_guide/horoscope_detail.dart';

class HoroscopeItem extends StatelessWidget {
  final Burc listelenenBurc;
  const HoroscopeItem({super.key, required this.listelenenBurc});

  @override
  Widget build(BuildContext context) {
    var myTextStyle = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListTile(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/horoscopeDetail',
                arguments: listelenenBurc,
              );
            },
            leading: Image.asset("images/" + listelenenBurc.burcKucukResim),
            title: Text(
              listelenenBurc.burcAdi,
              style: myTextStyle.headlineSmall,
            ),
            subtitle: Text(
              listelenenBurc.burcTarihi,
              style: myTextStyle.bodyMedium,
            ),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.pink),
          ),
        ),
      ),
    );
  }
}

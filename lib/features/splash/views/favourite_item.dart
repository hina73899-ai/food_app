import 'package:material_ui/material_ui.dart';

class FavouriteItem extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 2,
        itemBuilder: (context, index) {
          return Text("assds");
        },
      ),
    );
  }
}

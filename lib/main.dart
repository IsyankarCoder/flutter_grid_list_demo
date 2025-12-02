import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show debugPaintSizeEnabled;

void main() {
   debugPaintSizeEnabled=false;   
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const showGrid = false;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.amber),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Layout Demo')),
          body: Center(child:showGrid? _buildGrid():_buildList()),
          )
    );
      
  }

 // #doc regiongrid
  Widget _buildGrid(){
    return GridView.extent
    (maxCrossAxisExtent: 150,
     padding: const EdgeInsets.all(4),
     mainAxisSpacing: 4,
     crossAxisSpacing: 4,
     children:_buildGridTileList(30)
     
    );
  }

  //The images are saved  with names pic0.jpg,pic1.jpg...pic29.jpg
  //The List.generate() constructor allows an easy way to create
  //a list when objects have a predictable naming pattern..
  List<Widget> _buildGridTileList(int count)=>
    List.generate(count,(i)=> Image.asset('images/pic$i.jpg'));
   
   //#enddocregion grid

   //# docregion list
    ListTile _tile(String Title, String subTitle, IconData icon){
       return ListTile(
         title: Text(
           Title,
           style: const TextStyle(
               fontWeight: FontWeight.w500,
               fontSize: 20
           ),
         ),
      );
    }

    Widget _buildList(){
       return ListView(
         children: [
         _tile('CineArts at the Empire', '85 W Portal Ave', Icons.theaters),
        _tile('The Castro Theater', '429 Castro St', Icons.theaters),
        _tile('Alamo Drafthouse Cinema', '2550 Mission St', Icons.theaters),
        _tile('Roxie Theater', '3117 16th St', Icons.theaters),
        _tile(
          'United Artists Stonestown Twin',
          '501 Buckingham Way',
          Icons.theaters,
        ),
        _tile('AMC Metreon 16', '135 4th St #3000', Icons.theaters),
        const Divider(),
        _tile('K\'s Kitchen', '757 Monterey Blvd', Icons.restaurant),
        _tile('Emmy\'s Restaurant', '1923 Ocean Ave', Icons.restaurant),
        _tile('Chaiya Thai Restaurant', '272 Claremont Blvd', Icons.restaurant),
        _tile('La Ciccia', '291 30th St', Icons.restaurant),
         ],
 
      );
    }
   //# enddocregion

}
 
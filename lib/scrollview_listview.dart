import 'package:flutter/material.dart';

void main() {
  runApp(Scroll_View());
}

class Scroll_View extends StatelessWidget {

  final List<String> fruits=["Apple","Banana","Mango","Orange"];

   List<String> items=List.generate(1000, (index)=> "Item ${index+1}" ,);



  @override
  Widget build(BuildContext context) {
    var arrNames=['Raman','Kirti','Shital'];
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            title: Text("Hello world!"),
          ),

            body: LayoutBuilder(
              builder: (context, constraints) {
                int count = constraints.maxWidth > 600 ? 4 : 2;
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: count,
                  ),
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    return Card(
                      child: Center(
                        child: Text("Item ${index + 1}"),
                      ),
                    );
                  },
                );
              },
            ),





























        // Lazy Loader
        // ListView.builder(
           //   itemCount: items.length,
           //   itemBuilder: (context, index) {
           //   return ListTile(
           //     title: Text(items[index]),
           //   );
           // },)



        // Dynamic List rendering
        // ListView.builder(
           //   itemCount: fruits.length,
           //   itemBuilder: (context, index) {
           //   return ListTile(title: Text(fruits[index]),
           //   );
           // },)


// NestedScrollView(headerSliverBuilder: (context, innerBoxIsScrolled) {
           //   return[
           //     SliverAppBar(
           //       title: Text("Nested ScrollView"),
           //       floating: true,
           //     ),
           //   ];
           // },
           //   body: ListView.builder(
           //     itemCount: 20,
           //       itemBuilder: (context, index) {
           //         return ListTile(
           //           title: Text("Item ${index+1}"),
           //         );
           //       },
           //   ),
           // )















        // CustomScrollView(
           //   slivers: [
           //     SliverAppBar(
           //       title: Text("Custom ScrollView"),
           //       floating: true,
           //       expandedHeight: 150,
           //     ),
           //     SliverList(delegate: SliverChildBuilderDelegate(
           //       (context, index) {
           //         return ListTile(
           //           title: Text("Item ${index+1}"),
           //         );
           //       },
           //       childCount: 10,
           //     )),
           //
           //     SliverGrid(delegate: SliverChildBuilderDelegate((context, index) {
           //       return Card(child: Center(
           //         child: Text("$index"),
           //       ),);
           //     }, childCount: 12
           //     ), gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4)),
           //
           //     SliverToBoxAdapter(
           //       child: Container(
           //         height: 100,
           //         color: Colors.blue,
           //       ),
           //     )
           //   ],
           // )
           //






        // ListView.separated(itemBuilder:  (context, index) {
          //   // return Text(arrNames[index], style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),);
          //   return ListTile(
          //     leading: Text('${index+1}'),
          //     title: Text(arrNames[index]) ,
          //     subtitle:Text('Number') ,
          //     trailing: Icon(Icons.add),
          //
          //   );
          // },
          //   itemCount: arrNames.length,
          //   separatorBuilder: (context,index){
          //     return  Divider(height: 70,);
          //   },


          )

        //ListViewBuilder
        // body: ListView.builder(itemBuilder:  (context, index) {
        //   return Text(arrNames[index], style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),);
        //
        // },
        // itemCount: arrNames.length,
        //   itemExtent: 100,
        //   scrollDirection: Axis.horizontal,
        // )



      );


  }
}

// ListView
// body: ListView(
// scrollDirection: Axis.vertical,
// reverse: true,
// children: [
// Padding(padding: const EdgeInsets.all(8.0),
// child: Text('One', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
// ),
// Padding(padding: const EdgeInsets.all(8.0),
// child:Text('Two', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
// ),
// Padding(padding: const EdgeInsets.all(8.0),
// child:Text('Three', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
// ),
// Padding(padding: const EdgeInsets.all(8.0),
// child:Text('Four', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
// ),
// Padding(padding: const EdgeInsets.all(8.0),
// child:Text('Five', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
// ),
// ],




// ScrollView

//
// appBar: AppBar(
// title: Text("Hello world!"),
// ),
// body: Padding(
// padding: const EdgeInsets.all(8.0),
// child:SingleChildScrollView(
// child: Column(
// children: [
// Padding(
// padding: const EdgeInsets.only(bottom: 11),
// child:SingleChildScrollView(
// scrollDirection: Axis.horizontal,
//
// child: Row(
// children: [
// Container(
// margin: EdgeInsets.only(right: 11),
// height: 200,
// width: 200,
// color: Colors.teal,
// ),
// Container(
// margin: EdgeInsets.only(right: 11),
// height: 200,
// width: 200,
// color: Colors.green,
// ),
// Container(
// margin: EdgeInsets.only(right: 11),
// height: 200,
// width: 200,
// color: Colors.orange,
// ),
// Container(
// margin: EdgeInsets.only(right: 11),
// height: 200,
// width: 200,
// color: Colors.pink,
// )
// ],
// ),
// ),
// ),
//
// Container(
// margin: EdgeInsets.only(bottom: 11),
// height: 200,
// color: Colors.purple,
// ),
// Container(
// margin: EdgeInsets.only(bottom: 11),
// height: 200,
// color: Colors.yellow,
// ),
// Container(
// margin: EdgeInsets.only(bottom: 11),
// height: 200,
// color: Colors.grey,
// )
//
// ],
// ),
// ),
// ),
// ),
//

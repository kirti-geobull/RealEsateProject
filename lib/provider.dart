import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practice/ListMapProvider.dart';
import 'package:practice/list_page.dart';
import 'package:provider/provider.dart';

import 'counter_provider.dart';



void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ListMapProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CounterProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ListPage(),
      ),
    ),
  );
}


class Provider_Exa extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    print("Build Function called!");

    return Scaffold(
      appBar: AppBar(
        title: Text('provider'),
      ),
      body: Center(
        child:Consumer<CounterProvider>(
          builder: (ctx,_,__) {
            print("Consumer build funtion!!");
            return Text(
              // '${Provider
              //     .of<CounterProvider>(ctx,)
              //     .getCount()}',
              '${ctx.watch<CounterProvider>().getCount()}',
              style: const TextStyle(fontSize: 25),);
          },
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(onPressed: ()
          {
            context.read<CounterProvider>().decrementCount();
          },
            child:Icon(Icons.remove),
          ),
          FloatingActionButton(onPressed: ()
               {
                 // Provider.of<CounterProvider>(context,listen: false).incrementCount();
                 context.read<CounterProvider>().incrementCount(5);
               },
              child:Icon(Icons.add),

          ),
        ],
      ),

    );
  }


}

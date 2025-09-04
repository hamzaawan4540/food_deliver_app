import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food__delivery/themes/theme_provider.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: Text("Settings"),
        
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body:Column(
        children: [
         

          Container(
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(12)),
            margin: EdgeInsets.only(left:25, top: 10, right: 25),
            padding: EdgeInsets.all(25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [ 
            
             // Dark mode
            
            Text("Dark Mode" ,
             style: TextStyle(
              fontWeight: FontWeight.bold,
              color:  Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            
             // Switch
            
               CupertinoSwitch(value: Provider.of<ThemeProvider>(context, listen: false).isDarkMode,
                // ignore: non_constant_identifier_names
                onChanged: (Value)=> Provider.of<ThemeProvider>(context, listen: false).toggleTheme(),),

              ],
            ),
          )
        ],
      ) ,
    );
  }
}
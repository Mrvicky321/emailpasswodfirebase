import 'package:emailpasswodfirebase/curd/crud_screen.dart';
import 'package:emailpasswodfirebase/email_auth/auth_provider.dart';
import 'package:emailpasswodfirebase/firebase_options.dart';
import 'package:emailpasswodfirebase/email_auth/login_page.dart';
import 'package:emailpasswodfirebase/email_auth/register_page.dart';
import 'package:emailpasswodfirebase/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MultiProvider(
      providers: [
       ChangeNotifierProvider(create: (context) => AuthProviders(),),
       ChangeNotifierProvider(create: (context) => AuthProviders(),),
      ],
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}



// void main(){
//
// List<int>list=[10,23,45,65,47,87];
// List<int>addList=[];
// var temp=0;
// var len=list.length;
// for(int i=len;i<len;i++)
//   {
//     for(int j=len;j<=j+i;j++)
//       {
//         if(list[i]<list[j])
//           {
//             temp=list[i];
//             list[i]=list[j];
//             list[j]=temp;
//           }
//       }
//   }
// print(list[list.length-2]);
//
// }

//
// void main(){
//   List<int>list=[23,43,56,86,12,32];
//   var temp=0;
//   var len=list.length-1;
//   List<int>newList=[];
//   for(int i=len;i<len;i++)
//     {
//       for(int j=len;j<=i+1;j++)
//         {
//           if(list[i]<list[j])
//             {
//               temp=list[i];
//               list[i]=list[j];
//               list[j]=temp;
//             }
//         }
//     }
//
//   for(int i in len)
//     {
//       newList.add(i);
//     }
//   print(newList);
//
//
// }
//

//
// void main(){
//   var num=[1,2,6,4,5];
//   var revnum=[];
//   var len=num.length-1;
//   for(int i=len;i>=0;i--)
//     {
//       revnum.add(num[i]);
//     }
//   print(revnum);
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formvalidation/bloc/form_bloc.dart';
import 'package:formvalidation/signin.dart';


class formscreen extends StatelessWidget {
  const formscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
         Center(
           child: ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => SigninBloc(),
                child: signinform(),
              ),
            ));
           }, child: Text("signin with google")),
         )
        ],
      ),
    );
  }
}
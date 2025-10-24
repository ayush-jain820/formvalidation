import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formvalidation/bloc/form_bloc.dart';
import 'package:formvalidation/bloc/form_event.dart';
import 'package:formvalidation/bloc/form_state.dart';

class signinform extends StatefulWidget {
  const signinform({super.key});

  @override
  State<signinform> createState() => _signinformState();
}

class _signinformState extends State<signinform> {

  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("enter your email"),

            SizedBox(height: 10),
            BlocBuilder<SigninBloc, signinstate>(
              builder: (context, state) {
                if (state is signinerror) {
                  return Text(
                    state.errormsg,
                    style: TextStyle(color: Colors.red),
                  );
                } else {
                  return SizedBox();
                }
              },
            ),
            SizedBox(width: 200, child: TextField(
              controller: emailcontroller,
              onChanged: (val)=>{
                BlocProvider.of<SigninBloc>(context).add(signinchangedevent(emailcontroller.text,
                passwordcontroller.text)),
              },
            )),
            SizedBox(height: 20),
            Text("enter your password"),
            SizedBox(width: 200, child: TextField(
              controller: passwordcontroller,
              onChanged: (val)=>{
                BlocProvider.of<SigninBloc>(context).add(signinchangedevent(
                  emailcontroller.text, passwordcontroller.text
                )),
              },
            )),
            SizedBox(height: 20),

            BlocBuilder<SigninBloc, signinstate>(

              
              builder: (context, state) {
                if(state is signinloading){
                return Center(child: CircularProgressIndicator());
              }
                return ElevatedButton(
                  onPressed: () {
                    if(state is signinvalid){
                      BlocProvider.of<SigninBloc>(context).add(signinsubmitevent(
                        emailcontroller.text, passwordcontroller.text,
                      ));
                    }
                  },
                  
                  
                  child: Text("submit button"),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(150, 40),
                    backgroundColor: (state is signinloading)
                        ? Colors.grey
                        : Colors.blue,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

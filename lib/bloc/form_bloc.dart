import 'package:bloc/bloc.dart';
import 'package:formvalidation/bloc/form_event.dart';
import 'package:formvalidation/bloc/form_state.dart';

class SigninBloc extends Bloc<signinevent, signinstate> {
  SigninBloc() : super(signininitial()) {

    on<signinchangedevent>((event,emit){
        if(event.emailval.isEmpty || event.passwordval.isEmpty){
       emit(signinerror("pls eneter a emial and password"));

        

    }
    else if (event.passwordval.length < 6){
      emit(signinerror("password must be at least 6 char"));
    }
    else{
      emit(signinvalid());

    }

    });

    

    on<signinsubmitevent>((event, emit) {
      emit(signinloading());

      // Simulate a delay for signing in process
      Future.delayed(Duration(seconds: 2), () {
        // Here you would typically call an authentication service
        // For demonstration, we'll assume the sign-in is always successful
        emit(signininvalid());
      });
    
    });
    
  }
}

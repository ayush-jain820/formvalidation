abstract class signinevent{}


class signinchangedevent extends signinevent{

  final String emailval;
  final String passwordval;

  signinchangedevent( this.emailval, this.passwordval);
}
 class signinsubmitevent extends signinevent{
final String email;
final String password;

signinsubmitevent(this.email, this.password);


 }


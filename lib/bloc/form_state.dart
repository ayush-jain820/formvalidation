abstract class signinstate{}


class signininitial extends signinstate{}



class signininvalid extends signinstate{}


class signinvalid extends signinstate{}


class signinerror extends signinstate{


  final String errormsg;
  signinerror(this.errormsg);
}

class signinloading extends signinstate{}
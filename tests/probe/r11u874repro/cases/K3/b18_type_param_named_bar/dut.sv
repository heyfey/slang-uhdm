// K3: a class extends one of its own type parameters (named as the undeclared base of b01_undef)
class c #(type bar = int) extends bar;
  int x;
endclass

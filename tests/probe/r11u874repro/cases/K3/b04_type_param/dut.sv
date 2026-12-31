// K3: a class extends one of its own type parameters
class bar;
endclass
class c #(type T = bar) extends T;
  int x;
endclass

// K3: a class extends one of its own type parameters whose default is not a class
class c #(type T = int) extends T;
  int x;
endclass

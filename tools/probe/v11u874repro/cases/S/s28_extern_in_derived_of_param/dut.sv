class b #(type T = int);
endclass
class d extends b #(bit);
  extern function T f();
endclass

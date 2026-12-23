package p;
  parameter int K = 4;
endpackage
import p::*;
class reg_t #(type T = int);
  static function T create(); T t; t = new(); return t; endfunction
endclass
class C;
  typedef reg_t#(C) type_id;
  int x;
  function new(); x = 1; endfunction
  virtual function C create(); C tmp; tmp = new(); return tmp; endfunction
endclass
module top;
  C c;
  initial c = C::type_id::create();
endmodule

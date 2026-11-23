package p;
  parameter int K = 4;
endpackage
import p::*;
class reg_t #(type T = int);
  static function int create(); return 1; endfunction
endclass
class B;
  function int create(); return 2; endfunction
endclass
class D extends B;
  typedef reg_t#(D) type_id;
endclass
module top(output int r);
  initial r = D::type_id::create();
endmodule

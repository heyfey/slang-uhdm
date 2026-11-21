package p;
  parameter int K = 4;
  typedef logic [K-1:0] t;
endpackage
class C;
  static function p::t f(int a); return a; endfunction
endclass
module top(output logic [3:0] r);
  initial r = C::f(1);
endmodule

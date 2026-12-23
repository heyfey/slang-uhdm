package p;
  parameter int K = 4;
  parameter int J = 5;
endpackage
import p::*;
class R #(parameter int W = 8);
  localparam int L = 2;
  static function int f(int a); return a + W + L; endfunction
endclass
module top(output int r);
  initial r = R#(3)::f(1);
endmodule

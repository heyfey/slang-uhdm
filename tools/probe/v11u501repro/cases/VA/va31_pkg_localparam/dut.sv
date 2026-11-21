class U;
  static function int f(int a); return a + 2; endfunction
endclass
package p;
  localparam int K = U::f(4);
endpackage
module top(output int q);
  assign q = p::K;
endmodule

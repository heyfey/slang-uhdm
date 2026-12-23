class C;
  localparam int K = 3;
  static function int f(int a); return a + K; endfunction
endclass
package q;
  function int h(int a); return C::f(a); endfunction
endpackage
module top(output int r);
  initial r = q::h(1);
endmodule

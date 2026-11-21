class C;
  extern static function int f(int a);
endclass
function int C::f(int a); return a + 1; endfunction
module top(output int r);
  initial r = C::f(3);
endmodule

class R #(parameter int W = 8);
  extern static function int f(int a);
endclass
function int R::f(int a); return a + W; endfunction
module top(output int r);
  initial r = R#(3)::f(1);
endmodule

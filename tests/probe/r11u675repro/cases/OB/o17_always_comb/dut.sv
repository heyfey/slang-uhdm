class R;
  extern static function int f(int a);
endclass
function int R::f(int a);
  return a + 1;
endfunction
module top(input int i, output int o);
  always_comb o = R::f(i);
endmodule

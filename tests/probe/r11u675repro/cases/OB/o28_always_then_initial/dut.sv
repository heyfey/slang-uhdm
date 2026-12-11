class R;
  extern static function int f(int a);
endclass
function int R::f(int a);
  return a;
endfunction
module top(input int i, output int o);
  int x;
  always_comb o = R::f(i);
  initial x = R::f(2);
endmodule

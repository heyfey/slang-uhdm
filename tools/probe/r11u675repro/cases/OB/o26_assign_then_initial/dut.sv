class R;
  extern static function int f(int a);
endclass
function int R::f(int a);
  return a;
endfunction
module top(output int o);
  int x;
  assign o = R::f(1);
  initial x = R::f(2);
endmodule

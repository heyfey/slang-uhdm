class R;
  extern static function int f(int b);
endclass
function int R::f(int b);
  int c;
  if (b != 0) c = 1;
  while (b > 3) b--;
  return c;
endfunction
module top (output int y);
  initial y = R::f(2);
endmodule

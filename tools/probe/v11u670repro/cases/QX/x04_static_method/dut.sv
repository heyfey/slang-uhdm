class C;
  extern static function int f(int a);
endclass
function int C::f(int a);
  int b;
  b = a;
  while (b > 1) b--;
  return b;
endfunction
module top;
  initial begin int r; r = C::f(3); end
endmodule

class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
function int g(int a);
  R::f(a);
  return a;
endfunction
module top (output int y);
  final R::f(1);
  assign y = g(2);
endmodule

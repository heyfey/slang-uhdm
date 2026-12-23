class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
class S;
  extern static function int h(int a);
endclass
function int S::h(int a);
  return a;
endfunction
module top (output int y, output int z);
  final R::f(1);
  assign y = S::h(1);
  initial z = S::h(2);
endmodule

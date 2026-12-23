class R;
  extern static function int h(int a, int b = 5);
  extern static function void f(int a);
endclass
function int R::h(int a, int b = 5);
  return a + b;
endfunction
function void R::f(int a);
endfunction
interface ifc;
  int v;
  initial v = R::h(1);
endinterface
program pg;
  initial R::f(2);
endprogram
module top (output int y);
  ifc i();
  pg p();
  assign y = R::h(3, 4);
  final R::f(6);
endmodule

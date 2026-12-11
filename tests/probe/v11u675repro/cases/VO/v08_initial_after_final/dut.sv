class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module top;
  final R::f(1);
  initial R::f(2);
endmodule

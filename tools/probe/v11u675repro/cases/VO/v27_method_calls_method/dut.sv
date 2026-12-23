class R;
  extern static function void f(int a);
  extern static function void g(int a);
endclass
function void R::f(int a);
endfunction
function void R::g(int a);
  R::f(a);
endfunction
module top;
  initial R::g(1);
  initial R::f(2);
endmodule

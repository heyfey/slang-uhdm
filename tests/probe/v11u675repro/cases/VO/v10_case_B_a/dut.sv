class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module B;
  initial R::f(1);
endmodule
module a;
  initial R::f(2);
endmodule
module top;
  B u1();
  a u2();
endmodule

class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module m2;
  initial R::f(1);
endmodule
module m10;
  initial R::f(2);
endmodule
module top;
  m2 u1();
  m10 u2();
endmodule

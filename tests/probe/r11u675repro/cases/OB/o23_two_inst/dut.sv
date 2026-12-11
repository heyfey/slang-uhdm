class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module c;
  initial R::f(3, 4);
endmodule
module top;
  c u1();
  c u2();
endmodule

class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module zz #(parameter int P = 1);
  initial R::f(P);
endmodule
module top;
  zz #(.P(3)) u1();
  zz #(.P(4)) u2();
  initial R::f(2);
endmodule

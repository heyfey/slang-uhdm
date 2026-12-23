class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module m2;
  initial R::f(3, 4);
endmodule
module top;
  m2 u();
  initial begin
    R::f(1, 2);
  end
endmodule

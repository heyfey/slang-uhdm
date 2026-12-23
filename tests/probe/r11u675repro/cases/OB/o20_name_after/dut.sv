class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module zz;
  initial R::f(3, 4);
endmodule
module top;
  zz u();
  initial begin
    R::f(1, 2);
  end
endmodule

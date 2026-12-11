class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module zz;
  initial R::f(3);
endmodule
module top;
  if (1) begin : g
    initial R::f(1);
  end
  zz u();
endmodule

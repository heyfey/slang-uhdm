class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    initial R::f(i, 2);
  end
endmodule

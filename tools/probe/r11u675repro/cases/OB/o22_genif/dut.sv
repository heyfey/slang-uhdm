class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module top;
  if (1) begin : g
    initial R::f(1, 2);
  end
  initial R::f(3, 4);
endmodule

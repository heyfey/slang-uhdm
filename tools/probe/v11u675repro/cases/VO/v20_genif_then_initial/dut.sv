class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module top;
  if (1) begin : g
    initial R::f(1);
  end
  initial R::f(2);
endmodule

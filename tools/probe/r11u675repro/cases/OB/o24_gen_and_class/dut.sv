class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module top;
  if (1) begin : g
    initial R::f(1);
  end
endmodule
class S;
  static function void h();
    R::f(5);
  endfunction
endclass

class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
class S;
  static function void h();
    R::f(5);
  endfunction
endclass
module top;
  initial begin
    S::h();
    R::f(1);
  end
endmodule

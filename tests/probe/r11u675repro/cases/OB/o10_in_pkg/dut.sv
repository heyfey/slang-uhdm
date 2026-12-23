package p;
class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
endpackage
module top;
  initial begin
    p::R::f(1, 2);
  end
endmodule

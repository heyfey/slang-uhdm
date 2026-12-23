class R;
  extern static function void f(int a, int b = 2);
endclass
function void R::f(int a, int b = 2);
endfunction
module top;
  initial begin
    R::f(1);
  end
endmodule

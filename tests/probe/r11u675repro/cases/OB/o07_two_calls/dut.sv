class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module top;
  initial begin
    R::f(1, 2);
    R::f(3, 4);
  end
endmodule

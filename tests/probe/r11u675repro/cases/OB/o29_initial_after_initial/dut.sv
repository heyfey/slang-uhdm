class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module top;
  initial R::f(1);
  initial begin
    R::f(2);
  end
endmodule

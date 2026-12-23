class R;
  extern static function void f(int a);
  extern static function void g(int a);
endclass
function void R::f(int a);
endfunction
function void R::g(int a);
endfunction
module top;
  initial begin
    R::g(1);
    R::f(2);
  end
endmodule

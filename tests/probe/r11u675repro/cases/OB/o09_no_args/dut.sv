class R;
  extern static function void f();
endclass
function void R::f();
endfunction
module top;
  initial begin
    R::f();
  end
endmodule

class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module top;
  initial begin : blk
    R::f(1, 2);
  end
endmodule

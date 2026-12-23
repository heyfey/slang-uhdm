class R;
  extern static function int h(int a, int b = 5);
endclass
function int R::h(int a, int b = 5);
  return a + b;
endfunction
module top (output int y);
  initial y = R::h(3);
endmodule

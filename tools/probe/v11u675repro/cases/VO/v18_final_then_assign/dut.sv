class S;
  extern static function int h(int a);
endclass
function int S::h(int a);
  return a;
endfunction
module top (output int y);
  int z;
  final z = S::h(1);
  assign y = S::h(2);
endmodule

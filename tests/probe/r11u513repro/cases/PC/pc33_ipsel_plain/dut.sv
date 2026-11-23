class K;
  static function int f(int a); return a; endfunction
endclass
module top(input logic [15:0] x, output logic [1:0] y2);
  assign y2 = x[K::f(3) +: 2];
endmodule

class K;
  static function int f(int a); return a; endfunction
endclass
module top(input logic [3:0] x, output logic [15:0] y);
  assign y[K::f(3):0] = x;
  assign y[15:4] = '0;
endmodule

class K;
  static function int f(int a); return a; endfunction
endclass
module top(input logic [15:0] x, output logic [3:0] y);
  assign y = x[K::f(K::f(3)):0];
endmodule

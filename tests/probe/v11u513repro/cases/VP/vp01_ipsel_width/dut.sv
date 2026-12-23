class K;
  static function int f(int a); return a; endfunction
endclass
module top(input logic [15:0] x, output logic [3:0] y);
  assign y = x[0 +: K::f(4)];
endmodule

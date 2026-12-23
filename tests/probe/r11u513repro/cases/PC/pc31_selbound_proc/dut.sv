class K;
  localparam int V = 5;
  static function int f(int a); return a; endfunction
endclass
module top(input logic [15:0] x, output logic [7:0] y2);
  always_comb y2 = x[K::f(3):0];
endmodule

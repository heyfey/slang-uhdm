class R #(parameter int W = 8);
  localparam int L = 1;
  static function int f(int a); return a + L; endfunction
endclass
module top(input logic [15:0] x, output logic [7:0] y);
  always_comb y = x[7:R#()::f(0)];
endmodule

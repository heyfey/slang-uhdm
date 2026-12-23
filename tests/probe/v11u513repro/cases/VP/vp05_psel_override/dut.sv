class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(input logic [15:0] x, output logic [7:0] y);
  assign y = x[R#(2)::f(1):0];
endmodule

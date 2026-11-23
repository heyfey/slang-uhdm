class R #(parameter int W = 8);
  static function int f(int a); return a; endfunction
endclass
module top(input logic [15:0] x, output logic [3:0] y);
  assign y = x[R#(1)::f(6) -: R#(3)::f(4)];
endmodule

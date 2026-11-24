module m #(parameter N = 4) (input logic [N-1:0] a [N], b, output logic [N-1:0] y);
  assign y = a[0];
endmodule
module top;
  logic [3:0] x [4];
  logic [3:0] y;
  m #(4) u(.a(x), .b(x), .y(y));
endmodule

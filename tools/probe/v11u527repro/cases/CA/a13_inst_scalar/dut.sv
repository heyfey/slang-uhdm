module m(input logic [7:0] a, b [3:0], output logic [7:0] y);
  assign y = a;
endmodule
module top;
  logic [7:0] x, z, y;
  m u(.a(x), .b(z), .y(y));
endmodule

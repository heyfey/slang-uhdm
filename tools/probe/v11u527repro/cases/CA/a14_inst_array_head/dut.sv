module m(input logic [7:0] a [1:0], b, output logic [7:0] y);
  assign y = a[0];
endmodule
module top;
  logic [7:0] x [1:0];
  logic [7:0] z [1:0];
  logic [7:0] y;
  m u(.a(x), .b(z), .y(y));
endmodule

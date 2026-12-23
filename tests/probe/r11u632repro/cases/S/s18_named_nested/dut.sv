module inner(input logic [15:0] a, output logic [7:0] y);
  assign y = a[7:0];
endmodule
module top(input logic [7:0] r1, input logic [3:0] r2, input logic [3:0] r3, output logic [7:0] y);
  inner u(.a({{r3, r2}, r1}), .y(y));
endmodule

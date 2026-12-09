module inner(input logic [15:0] a, output logic [7:0] y);
  assign y = a[7:0];
endmodule
module top(input logic [15:0] r, output logic [7:0] y);
  inner u({r[15:8], r[7:0]}, y);
endmodule

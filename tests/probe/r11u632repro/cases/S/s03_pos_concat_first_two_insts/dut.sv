module inner(input logic [15:0] a, output logic [7:0] y);
  assign y = a[7:0];
endmodule
module top(input logic [7:0] r1, input logic [7:0] r2, output logic [7:0] y, output logic [7:0] z);
  inner u1({r2, r1}, y), u2({r1, r2}, z);
endmodule

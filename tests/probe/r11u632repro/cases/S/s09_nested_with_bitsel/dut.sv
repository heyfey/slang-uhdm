module inner(input logic [15:0] a, output logic [7:0] y);
  assign y = a[7:0];
endmodule
module top(input logic [14:0] r, input logic w, output logic [7:0] y);
  inner u({{r[0], w}, r[14:1]}, y);
endmodule

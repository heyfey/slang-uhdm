module inner3(input logic [15:0] a, input logic b, output logic [7:0] y);
  assign y = a[7:0] ^ {8{b}};
endmodule
module top(input logic [7:0] r1, input logic [7:0] r2, input logic e, output logic [7:0] y);
  inner3 u({r2, r1}, e, y);
endmodule

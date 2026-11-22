module top(input logic [3:0] a, b, c, output logic [2:0] y);
  assign y = {a, {b, c}}[6:4];
endmodule

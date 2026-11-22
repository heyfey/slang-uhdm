module top(input logic [3:0] a, b, output logic [4:0] y);
  assign y = {a, b}[5:2] + 1;
endmodule

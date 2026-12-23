module top(input logic [3:0] a, b, output logic y, output logic [1:0] z);
  assign y = {a, b}[3'd5];
  assign z = {a, b}[4'h7:4'h6];
endmodule

module top(input logic [7:0] c, output logic [3:0] e);
  assign e = {c, c}[11:8];
endmodule

module top(input logic [7:0] c, output logic [15:0] e);
  assign e = {2{c}};
endmodule

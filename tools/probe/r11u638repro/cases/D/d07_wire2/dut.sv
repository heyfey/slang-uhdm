typedef logic [3:0] T;
module top(input logic [15:0] y, output logic o);
  wire T [1:0][1:0] x;
  assign x = y;
  assign o = x[0][0][0];
endmodule

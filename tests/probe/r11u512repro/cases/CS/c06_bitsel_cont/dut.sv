module top(input logic [3:0] x, input logic [3:0] y, output logic o);
  assign o = {x, y}[6];
endmodule

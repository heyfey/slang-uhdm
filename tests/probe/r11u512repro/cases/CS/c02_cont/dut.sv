module top(input logic [3:0] x, input logic [3:0] y, output logic [1:0] o);
  assign o = {x, y}[4:3];
endmodule

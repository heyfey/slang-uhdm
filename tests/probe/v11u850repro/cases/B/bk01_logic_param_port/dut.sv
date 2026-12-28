module top #(parameter logic [3:0] LW = 4'd3) (input logic [7:0] a, output logic [7:0] y);
  assign y = (LW)'(a);
endmodule

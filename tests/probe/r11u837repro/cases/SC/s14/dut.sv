module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  assign o = $signed($countones(4'b1011));
  assign w = x;
endmodule

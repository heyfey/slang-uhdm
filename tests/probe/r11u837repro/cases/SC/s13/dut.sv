module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  parameter real R = 21.37;
  assign o = $rtoi(R);
  assign w = x;
endmodule

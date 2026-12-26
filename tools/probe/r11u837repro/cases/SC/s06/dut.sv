module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  wire [31:0] n = $rtoi(21.37);
  assign o = n;
  assign w = x;
endmodule

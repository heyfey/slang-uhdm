module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  parameter int P = $;
  assign o = $isunbounded(P);
  assign w = x;
endmodule

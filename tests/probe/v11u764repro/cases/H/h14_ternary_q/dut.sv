package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(input logic s, output logic [3:0] o);
  always_comb o = s ? pk::SD : pk::SO;
endmodule

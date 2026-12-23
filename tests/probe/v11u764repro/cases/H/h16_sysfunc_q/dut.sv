package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(output logic [31:0] o);
  always_comb o = $clog2(pk::SO) + $bits(pk::SD);
endmodule

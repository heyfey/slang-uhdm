package p;
  parameter logic [7:0] W = 8'({4'h1, 4'h2});
endpackage
module dut import p::*; (output logic [7:0] o);
  always_comb o = W;
endmodule

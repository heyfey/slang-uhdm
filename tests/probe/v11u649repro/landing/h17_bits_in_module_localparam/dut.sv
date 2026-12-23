package p;
  parameter logic [7:0] W = 8'({4'h1, 4'h2});
endpackage
module dut(output logic [7:0] o);
  import p::*;
  localparam int L = $bits(W);
  assign o = L;
endmodule

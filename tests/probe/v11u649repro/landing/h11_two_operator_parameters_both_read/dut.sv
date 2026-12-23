package p;
  parameter logic [7:0] W = 8'({4'h1, 4'h2});
  parameter logic [7:0] V = ~8'h0f;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = W ^ V;
endmodule

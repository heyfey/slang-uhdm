package p;
  typedef logic [7:0] w_t;
  parameter logic [7:0] W = 8'({4'h1, 4'h2});
endpackage
module dut(output logic [7:0] o);
  import p::*;
  logic [$bits(w_t)-1:0] b;
  assign b = W;
  assign o = b;
endmodule

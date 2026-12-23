package p;
  parameter logic [7:0] W = 8'({4'h1, 4'h2});
endpackage
module child(output logic [7:0] o);
  import p::*;
  assign o = W;
endmodule
module dut(output logic [7:0] a, output logic [7:0] b);
  child c0(.o(a));
  child c1(.o(b));
endmodule

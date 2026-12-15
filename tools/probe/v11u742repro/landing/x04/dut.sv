package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  typedef logic [W:0] w_t;
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  t_t n0, n1;
  wire t_t n2;
  var t_t n3;
  w_t n4;
  assign n0 = a;
  assign n1 = ~n0;
  assign n2 = n1;
  always_comb n3 = n2;
  assign n4 = {1'b0, n3};
  assign b = n4[3:0];
endmodule
module dut import p::*; (input logic [3:0] a, output logic [3:0] b, output logic [3:0] c);
  t_t m0, m1;
  wire t_t m2;
  w_t m3;
  assign m0 = a;
  assign m1 = m0;
  assign m2 = m1;
  assign m3 = {1'b1, m2};
  if (W > 2) begin : g
    t_t gn;
    assign gn = m2;
  end
  leaf u (.a(m3[3:0]), .b(b));
  assign c = g.gn;
endmodule

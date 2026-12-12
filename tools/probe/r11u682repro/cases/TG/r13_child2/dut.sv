module c(input logic [1:0] a, output logic [1:0] o);
  typedef logic [1:0] t;
  for (genvar i = 0; i < 2; i++) begin : g
    t w [2];
  end
  assign o = a;
endmodule
module top(input logic [1:0] a, output logic [1:0] o1, o2);
  c u1(a, o1);
  c u2(a, o2);
endmodule

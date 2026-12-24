module sub #(parameter int N = 2) (input logic [N<<1:0] x, output logic o);
  assign o = x[0];
endmodule
module top (input logic [6:0] a, output logic o1, output logic o2);
  sub #(.N(3)) s1 (.x(a), .o(o1));
  sub s2 (.x(a[4:0]), .o(o2));
endmodule

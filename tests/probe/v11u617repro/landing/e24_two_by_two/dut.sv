module leaf #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  always_comb begin o = 1'b0; foreach (s[i]) o |= s[i]; end
endmodule
module mid #(parameter int M = 2) (input logic [M-1:0] s, input logic [M:0] t, output logic o, p);
  leaf #(.N(M)) x (.s(s), .o(o));
  leaf #(.N(M+1)) y (.s(t), .o(p));
endmodule
module dut (input logic [1:0] s, input logic [2:0] t, input logic [3:0] u, input logic [4:0] v, output logic [3:0] o);
  mid m0 (.s(s), .t(t), .o(o[0]), .p(o[1]));
  mid #(.M(4)) m1 (.s(u), .t(v), .o(o[2]), .p(o[3]));
endmodule

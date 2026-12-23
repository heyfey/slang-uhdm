module a #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  always_comb begin o = 1'b0; foreach (s[i]) o |= s[i]; end
endmodule
module b #(parameter int N = 5) (input logic [N+1:0] s, output logic o);
  always_comb begin o = 1'b0; foreach (s[i]) o ^= s[i]; end
endmodule
module dut (input logic [2:0] s, input logic [6:0] t, output logic o, p);
  a ua (.s(s), .o(o));
  b ub (.s(t), .o(p));
endmodule

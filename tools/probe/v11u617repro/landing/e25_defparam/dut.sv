module leaf #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  always_comb begin o = 1'b0; foreach (s[i]) o |= s[i]; end
endmodule
module dut (input logic [4:0] s, output logic o);
  leaf x (.s(s), .o(o));
  defparam x.N = 5;
endmodule

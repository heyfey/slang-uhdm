module a22_zero_neg #(parameter int N = 1, parameter int Z = 0) ();
  logic [3:0] a [N];
  logic [3:0] b [N + Z];
  logic [3:0] c [Z + 2];
endmodule

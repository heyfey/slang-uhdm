module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  assign q = d + 8'(P);
endmodule
module mid #(parameter int N = 2) (input logic [7:0] b);
  logic [3:0] a [N];
  for (genvar i = 0; i < N; i++) begin : g
    logic [7:0] v;
    sub u (.d($bits(a[i])'(b) + 8'(N)), .q(v));
  end
endmodule
module top (input logic [7:0] b);
  mid #(.N(3)) m (.b(b));
endmodule

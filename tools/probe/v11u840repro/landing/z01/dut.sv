module top #(parameter int N = 4) (
  input  logic [7:0] a [N],
  output logic [7:0] y [N],
  output logic [3:0] z [N]
);
  for (genvar i = 0; i < N; i++) begin : g
    assign y[i] = $bits(a[i])'(i);
    localparam int W = $bits(a[i]);
    always_comb z[i] = 4'(W'(i) + $bits(z[i])'(1));
  end
endmodule

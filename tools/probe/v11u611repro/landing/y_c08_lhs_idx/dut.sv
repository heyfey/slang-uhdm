module mid #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
  end
  assign g[N-1].r = ~x;
  assign g[0].r = x;
  assign y = g[N-1].r;
endmodule
module dut;
  mid u ();
  mid w ();
endmodule

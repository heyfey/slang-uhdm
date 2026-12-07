module mid #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    for (genvar j = 0; j < N; j++) begin : h
      logic [3:0] r;
      assign r = x ^ (i + j);
    end
  end
  assign y = ~g[N-1].h[N-1].r;
endmodule
module dut;
  mid u ();
  mid w ();
endmodule

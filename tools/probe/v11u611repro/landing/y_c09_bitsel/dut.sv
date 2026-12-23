module mid #(parameter int N = 2) (input logic [3:0] x, output logic y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y = ~g[N-1].r[N];
endmodule
module dut;
  mid u ();
  mid w ();
endmodule

module mid #(parameter int N = 2) (input logic [3:0] x, output logic [7:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y = {g[N-1].r, g[0].r};
endmodule
module dut;
  mid u ();
  mid w ();
endmodule

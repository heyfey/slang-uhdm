module mid #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  localparam int L = N - 1;
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y = ~g[L].r;
endmodule
module dut;
  mid u ();
  mid w ();
endmodule

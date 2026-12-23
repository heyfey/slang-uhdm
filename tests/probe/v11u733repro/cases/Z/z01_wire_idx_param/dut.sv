module ch #(parameter int unsigned NR = 1, parameter int unsigned W = 4)
  (input logic [7:0] w [NR][W], output logic [7:0] o [W]);
  for (genvar i = 0; i < W; i++) begin : g
    assign o[i] = w[NR-1][i];
  end
endmodule
module dut (input logic [7:0] w [1][4], output logic [7:0] a [4]);
  ch u0 (.w(w), .o(a));
endmodule

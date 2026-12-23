module top #(parameter int W = 8) (output logic [3:0][1:0][2:0] o);
  for (genvar k = 0; k < 1; k++) begin : g
    localparam int N = W / 4;
    logic [3:0][N-1:0][2:0] m;
    for (genvar j = 0; j < W; j++) begin : h
      assign m[j / N][j % N] = j;
    end
    assign o = m;
  end
endmodule

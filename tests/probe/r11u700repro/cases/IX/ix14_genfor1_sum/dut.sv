module top #(parameter int W = 8) (input logic [7:0] i, output logic [3:0][1:0][2:0] o);
  localparam int N = W / 4;
  logic [3:0][N-1:0][2:0] m;
  for (genvar j = 0; j < 1; j++) begin : h
    assign m[j + N][N - 1] = 3'd1;
  end
  assign o = m;
endmodule

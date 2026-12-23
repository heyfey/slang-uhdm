module top #(parameter int W = 8) (input logic [7:0] i, output logic [3:0][1:0][2:0] o, output logic [7:0] q);
  localparam int N = W / 4;
  logic [3:0][N-1:0][2:0] m;
  logic [15:0] v;
  if (1) begin : h
    assign m[N][0] = 3'd1;
    assign m[N + 1][0] = 3'd2;
  end
  assign o = m;
endmodule

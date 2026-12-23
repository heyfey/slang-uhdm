module top #(parameter int W = 8) (input logic [7:0] i, input logic [3:0][1:0][2:0] mi, output logic [3:0][1:0][2:0] o, output logic [7:0] q, output logic [15:0] r);
  localparam int N = W / 4;
  logic [3:0][N-1:0][2:0] m;
  logic [15:0] v;
  if (1) begin : h
    assign m[1 / N][1 % N] = 3'd1;
  end
  assign o = m;
endmodule

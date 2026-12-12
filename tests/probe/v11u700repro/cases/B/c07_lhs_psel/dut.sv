module top #(parameter int W = 8) (input logic [7:0] i, input logic [3:0][1:0][2:0] mi, output logic [3:0][1:0][2:0] o, output logic [7:0] q, output logic [15:0] r);
  localparam int N = W / 4;
  logic [3:0][N-1:0][2:0] m;
  logic [15:0] v;
  for (genvar j = 0; j < 4; j++) begin : h
    assign r[N*j+N-1 : N*j] = i[N-1:0];
  end
  assign o = m;
endmodule

package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter int PI = 12;
  parameter int NI = -3;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
  parameter logic [7:0] HX = 8'hA5;
  parameter logic [1:0] BN = 2'b10;
endpackage
module top import pk::*; #(parameter int N = 2) (input logic clk, output logic [31:0] q [N][9]);
  for (genvar i = 0; i < N; i++) begin : g
    for (genvar j = 0; j < 1; j++) begin : h
      always_ff @(posedge clk) begin
        q[i][0] <= SD;
        q[i][1] <= UD;
        q[i][2] <= PI;
        q[i][3] <= NI;
        q[i][4] <= SSD;
        q[i][5] <= SO;
        q[i][6] <= UO;
        q[i][7] <= HX;
        q[i][8] <= BN;
      end
    end
  end
endmodule

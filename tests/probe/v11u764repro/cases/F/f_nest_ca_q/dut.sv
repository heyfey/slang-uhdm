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
module top #(parameter int N = 2) (input logic clk, output logic [31:0] q [N][9]);
  for (genvar i = 0; i < N; i++) begin : g
    for (genvar j = 0; j < 1; j++) begin : h
      assign q[i][0] = pk::SD;
      assign q[i][1] = pk::UD;
      assign q[i][2] = pk::PI;
      assign q[i][3] = pk::NI;
      assign q[i][4] = pk::SSD;
      assign q[i][5] = pk::SO;
      assign q[i][6] = pk::UO;
      assign q[i][7] = pk::HX;
      assign q[i][8] = pk::BN;
    end
  end
endmodule

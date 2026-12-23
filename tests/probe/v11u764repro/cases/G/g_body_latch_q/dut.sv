package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
endpackage
module top #(parameter int N = 2) (input logic clk, input logic [31:0] a, output logic [31:0] q [N][5]);
  always_latch begin
    if (clk) q[0][0] <= pk::SD;
    if (clk) q[0][1] <= pk::UD;
    if (clk) q[0][2] <= pk::SSD;
    if (clk) q[0][3] <= pk::SO;
    if (clk) q[0][4] <= pk::UO;
  end
endmodule

package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
endpackage
module top #(parameter int N = 2) (input logic clk, input logic [31:0] a, output logic [31:0] q [N][5]);
  for (genvar i = 0; i < N; i++) begin : g
    assign q[i][0] = a + pk::SD;
    assign q[i][1] = a + pk::UD;
    assign q[i][2] = a + pk::SSD;
    assign q[i][3] = a + pk::SO;
    assign q[i][4] = a + pk::UO;
  end
endmodule

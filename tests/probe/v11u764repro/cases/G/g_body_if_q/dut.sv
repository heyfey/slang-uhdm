package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
endpackage
module top #(parameter int N = 2) (input logic clk, input logic [31:0] a, output logic [31:0] q [N][5]);
  always_ff @(posedge clk) begin
    if (a == pk::SD) q[0][0] <= a;
    if (a == pk::UD) q[0][1] <= a;
    if (a == pk::SSD) q[0][2] <= a;
    if (a == pk::SO) q[0][3] <= a;
    if (a == pk::UO) q[0][4] <= a;
  end
endmodule

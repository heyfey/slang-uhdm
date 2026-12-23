package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
endpackage
module top #(parameter int N = 2) (input logic clk, input logic [31:0] a, output logic [31:0] q [N][5]);
  task automatic t(output logic [31:0] o [5]);
    o[0] = pk::SD;
    o[1] = pk::UD;
    o[2] = pk::SSD;
    o[3] = pk::SO;
    o[4] = pk::UO;
  endtask
  always_comb t(q[0]);
endmodule

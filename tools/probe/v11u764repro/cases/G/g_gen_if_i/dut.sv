package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
endpackage
module top import pk::*; #(parameter int N = 2) (input logic clk, input logic [31:0] a, output logic [31:0] q [N][5]);
  for (genvar i = 0; i < N; i++) begin : g
    always_ff @(posedge clk) begin
      if (a == SD) q[i][0] <= a;
      if (a == UD) q[i][1] <= a;
      if (a == SSD) q[i][2] <= a;
      if (a == SO) q[i][3] <= a;
      if (a == UO) q[i][4] <= a;
    end
  end
endmodule

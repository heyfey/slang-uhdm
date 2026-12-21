package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(input logic clk, output logic [3:0] o, output logic [3:0] p);
  localparam logic [3:0] L = pk::SD;
  localparam logic [3:0] M = pk::SO;
  always_ff @(posedge clk) begin
    o <= L;
    p <= M;
  end
endmodule

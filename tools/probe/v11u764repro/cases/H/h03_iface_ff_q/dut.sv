package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
interface ifc(input logic clk);
  logic [3:0] x, y;
  always_ff @(posedge clk) begin
    x <= pk::SD;
    y <= pk::SO;
  end
endinterface
module top(input logic clk);
  ifc i(clk);
endmodule

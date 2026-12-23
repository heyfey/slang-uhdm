module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  if (1) begin : g
    sub u(.clk(clk));
  end
  assign o = g.u.arr[1][3:0];
endmodule

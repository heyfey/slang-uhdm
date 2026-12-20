module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o [3]);
  sub u(.clk(clk));
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = u.arr[i][4 +: 4];
  end
endmodule

module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module snk(input logic [3:0] x, output logic [3:0] y);
  assign y = x;
endmodule
module top(input logic clk, output logic [3:0] o [2]);
  sub u(.clk(clk));
  for (genvar i = 0; i < 2; i++) begin : g
    snk s(.x(u.arr[i][3:0]), .y(o[i]));
  end
endmodule

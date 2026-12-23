module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module sink(input logic [31:0] i);
endmodule
module top(input logic clk);
  child u(.clk(clk));
  sink k(.i(u.arr[3][31:0]));
endmodule

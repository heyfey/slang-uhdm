module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module mid(input logic clk);
  child v(.clk(clk));
endmodule
module top(input logic clk, output logic [31:0] o);
  mid u(.clk(clk));
  assign o = u.v.arr[3][31:0];
endmodule

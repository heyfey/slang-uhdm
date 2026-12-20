module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module top(input logic clk, input logic s, output logic [31:0] o);
  child u(.clk(clk));
  assign o = s ? u.arr[3][31:0] : 32'd0;
endmodule

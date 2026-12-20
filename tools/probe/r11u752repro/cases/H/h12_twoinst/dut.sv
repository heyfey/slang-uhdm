module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module top(input logic clk, output logic [31:0] o, output logic [31:0] p);
  child u1(.clk(clk));
  child u2(.clk(clk));
  assign o = u1.arr[3][31:0];
  assign p = u2.arr[5][63:32];
endmodule

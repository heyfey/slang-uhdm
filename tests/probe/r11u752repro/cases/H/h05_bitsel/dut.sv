module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module top(input logic clk, output logic o);
  child u(.clk(clk));
  always_ff @(posedge clk) o <= u.arr[3][5];
endmodule

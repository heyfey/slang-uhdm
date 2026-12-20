module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module top(input logic clk, output logic [3:0] o);
  child u(.clk(clk));
  if (1) begin : g
    assign o = u.arr[3][8 +: 4];
  end
endmodule

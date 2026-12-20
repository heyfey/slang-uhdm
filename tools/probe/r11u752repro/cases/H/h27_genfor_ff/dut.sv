module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module top(input logic clk, output logic [7:0] o [0:2]);
  child u(.clk(clk));
  for (genvar i = 0; i < 3; i++) begin : g
    always_ff @(posedge clk) o[i] <= u.arr[i][7:0];
  end
endmodule

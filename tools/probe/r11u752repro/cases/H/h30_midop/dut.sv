module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module top(input logic clk, output logic [31:0] o);
  for (genvar i = 0; i < 2; i++) begin : b
    child u(.clk(clk));
  end
  if (1) begin : g
    assign o = b[0+1].u.arr[3][31:0];
  end
endmodule

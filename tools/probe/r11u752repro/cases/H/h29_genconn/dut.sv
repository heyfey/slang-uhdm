module child(input logic clk);
  logic [63:0] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module sink(input logic [31:0] i);
endmodule
module top(input logic clk);
  for (genvar i = 0; i < 2; i++) begin : b
    child u(.clk(clk));
  end
  for (genvar j = 0; j < 2; j++) begin : k
    sink s(.i(b[j].u.arr[3][31:0]));
  end
endmodule

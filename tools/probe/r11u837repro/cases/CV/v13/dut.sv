module top(input logic clk, input logic [3:0] x, output logic [95:0] o);
  int a = 3;
  always @(posedge clk) a = a + 1;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i*32 +: 32] = a;
  end
endmodule

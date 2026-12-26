module top(input logic clk, input logic [31:0] t, output logic [95:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    int a = 3;
    always_ff @(posedge clk) a <= t;
    assign o[i*32 +: 32] = a;
  end
endmodule

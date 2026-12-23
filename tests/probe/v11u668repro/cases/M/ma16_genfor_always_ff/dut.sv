module top(input logic clk, input logic [1:0] a, input logic [3:0] d, output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    bit [3:0] m [4];
    always_ff @(posedge clk) m[a] <= d;
    assign y[i] = ^m[a];
  end
endmodule

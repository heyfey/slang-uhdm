module top(input logic clk, output enum logic [1:0] {A, B} st);
  always_ff @(posedge clk) st <= B;
endmodule

module top(input logic clk, output int o);
  always_ff @(posedge clk) begin
    int la [2:-1];
    la[0] = 1;
    o <= la[0];
  end
endmodule

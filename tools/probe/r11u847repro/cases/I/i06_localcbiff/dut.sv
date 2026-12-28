module top (input logic clk, input logic e);
  clocking cb @(posedge clk);
  endclocking
  initial begin
    @(cb iff e);
  end
endmodule

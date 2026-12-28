module top(input logic clk, output logic y);
  default clocking cb @(posedge clk); endclocking
  initial begin
    ##2 y = 1;
  end
endmodule

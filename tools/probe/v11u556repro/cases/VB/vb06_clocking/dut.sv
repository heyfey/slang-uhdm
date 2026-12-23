logic req;
module top(input logic clk, output logic o);
  clocking cb @(posedge clk);
    input req;
  endclocking
  always @(posedge clk) o <= cb.req;
endmodule

// landing 876 z02: delays whose value is a macro
`define HALF 5
`define D 2
module top (input a, input d, output y, output reg q);
  reg clk = 0;
  always #`HALF clk = ~clk;
  assign #`D y = a;
  always @(posedge clk) q <= #`D d;
  initial begin
    # `HALF q = 1'b0;
    #(`D) q = 1'b1;
  end
endmodule

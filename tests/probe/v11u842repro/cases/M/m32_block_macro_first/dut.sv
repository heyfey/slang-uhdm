`define VD int x = 1; int i = 2;
module top(output int o);
  always_comb begin : b
    `VD
    o = x + i;
  end
endmodule

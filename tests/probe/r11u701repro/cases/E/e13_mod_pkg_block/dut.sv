package pk; typedef logic [3:0] T; endpackage
module top(input logic [3:0] a, output logic [3:0] y);
  import pk::*;
  always_comb begin : blk
    T t [2];
    t[0] = a;
    y = t[0];
  end
endmodule

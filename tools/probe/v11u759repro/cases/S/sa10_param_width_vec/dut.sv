package pk;
  localparam int W = 4;
  logic [W-1:0] pv;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule

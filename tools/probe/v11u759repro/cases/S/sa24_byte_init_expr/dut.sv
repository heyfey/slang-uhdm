package pk;
  localparam int K = 2;
  byte by = K + 1;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule

package pk;
  struct packed { bit x; bit [2:0] y; } sv;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule

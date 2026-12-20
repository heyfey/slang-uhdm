package pk;
  bit a;
  logic [3:0] v;
  string s;
endpackage
module top;
  import pk::*;
  initial begin a = 1; v = 2; s = "x"; end
endmodule

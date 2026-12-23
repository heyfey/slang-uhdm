package pk;
  class item; int id; endclass
  item a, b;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule

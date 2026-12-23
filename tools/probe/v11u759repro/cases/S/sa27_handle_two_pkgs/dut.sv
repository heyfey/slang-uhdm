package pa;
  class item; int id; endclass
endpackage
package pk;
  pa::item h;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule

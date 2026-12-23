parameter int P = 1;
package pk;
  parameter int P = 2;
endpackage
module sub(input int i, output int o);
  assign o = i;
endmodule
module top(output int c, output int x);
  initial begin : blk
    import pk::*;
    x = P;
  end
endmodule
bind top sub u(.i(P), .o(c));

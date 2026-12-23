package pk;
   parameter int P = 4 + 4;
endpackage
module top(output int o);
   import pk::*;
   logic [$clog2(P)-1:0] b = '1;
   assign o = int'(b);
endmodule

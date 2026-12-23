package pk;
   parameter P = 1 + 1;
endpackage
module top(output int o);
   import pk::*;
   logic [$bits(P)-1:0] b = '1;
   assign o = int'(b);
endmodule

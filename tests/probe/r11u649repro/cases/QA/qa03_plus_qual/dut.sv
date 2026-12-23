package pk;
   parameter logic [2:0] P = 3'h1 + 3'h1;
endpackage
module top(output int o);
   import pk::*;
   logic [$bits(pk::P)-1:0] b = '1;
   assign o = int'(b);
endmodule

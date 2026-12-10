package pk;
   parameter [2:0] P = ~3'h1;
endpackage
module top(output int o);
   import pk::*;
   assign o = P;
endmodule

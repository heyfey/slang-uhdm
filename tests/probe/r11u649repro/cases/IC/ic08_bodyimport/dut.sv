package pk;
   parameter logic [2:0] P = 3'({3'h1});
endpackage
module top(output int o);
   import pk::*;
   assign o = 0;
endmodule

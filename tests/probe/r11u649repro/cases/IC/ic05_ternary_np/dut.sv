package pk;
   parameter logic [2:0] Q = 3'h2;
   parameter logic [2:0] P = 1 ? 3'h1 : 3'h2;
endpackage
module top(output int o);
   import pk::*;
   assign o = 0;
endmodule

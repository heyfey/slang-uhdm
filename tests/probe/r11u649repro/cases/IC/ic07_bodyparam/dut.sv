package pk;
   parameter logic [2:0] P = 3'({3'h1});
endpackage
module top import pk::*; (output int o);
   parameter int X = 1;
   assign o = 0;
endmodule

package pk;
   parameter P = 3'({3'h1});
endpackage
module top import pk::*; (output int o);
   assign o = 0;
endmodule

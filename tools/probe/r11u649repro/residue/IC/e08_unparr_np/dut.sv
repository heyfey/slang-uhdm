package pk;
   parameter int P [2] = '{1 + 1, 3};
endpackage
module top import pk::*; (output int o);
   assign o = 0;
endmodule

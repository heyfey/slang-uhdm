package pk;
   parameter int W = 32;
   typedef logic [W-1:0] t_t;
endpackage
module top import pk::*; (output int o);
   t_t v;
   assign v = 1;
   assign o = v;
endmodule

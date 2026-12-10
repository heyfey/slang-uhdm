package pk;
   parameter int W = 32;
   typedef logic [W-1:0] t_t;
endpackage
module top import pk::*; #(parameter t_t P = 32'h1) (output int o);
   assign o = P;
endmodule

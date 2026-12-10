package pk;
   parameter logic [1:0][1:0] P = {4'h5};
endpackage
module top(output int o);
   import pk::*;
   logic [$bits(P)-1:0] b = '1;
   assign o = int'(b);
endmodule

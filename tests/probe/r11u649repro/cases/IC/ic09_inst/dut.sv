package pk;
   parameter logic [2:0] P = 3'({3'h1});
endpackage
module sub(output int o);
   import pk::*;
   assign o = P;
endmodule
module top(output int o);
   sub u(.o(o));
endmodule

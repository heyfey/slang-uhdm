package pk;
   parameter logic [7:0] P = 8'({2{4'h3}});
endpackage
module top import pk::*; (output int o);
   assign o = 0;
endmodule

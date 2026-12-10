package pk;
   parameter logic [2:0] Q = 3'h2;
   parameter logic [2:0] P = unsigned'(3'h1);
endpackage
module top import pk::*; #(parameter int X = 1) (output int o);
   assign o = 0;
endmodule
